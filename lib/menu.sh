#!/usr/bin/env bash
# menu.sh - render category and tool menus, hotkey-driven.

# Pick a single-letter hotkey for a label, avoiding clashes.
# Result is written into the global PICKED_KEY (NOT echoed). USED_KEYS must be
# the caller's associative array (we mutate it in-place - no subshell).
# Try each char of the label first (case-sensitive: lowercase, then uppercase),
# then fall back to a-z, A-Z, 0-9.
_menu_pick_hotkey() {
    local label="$1" plain i ch
    plain="${label//[^a-zA-Z0-9]/}"
    # First pass: lowercase letters of the label.
    local lower="${plain,,}"
    for (( i=0; i<${#lower}; i++ )); do
        ch="${lower:i:1}"
        if [ -z "${USED_KEYS[$ch]-}" ]; then
            USED_KEYS[$ch]="$ch"
            PICKED_KEY="$ch"
            return 0
        fi
    done
    # Second pass: uppercase letters of the label (lets system->S if s is taken).
    local upper="${plain^^}"
    for (( i=0; i<${#upper}; i++ )); do
        ch="${upper:i:1}"
        if [ -z "${USED_KEYS[$ch]-}" ]; then
            USED_KEYS[$ch]="$ch"
            PICKED_KEY="$ch"
            return 0
        fi
    done
    # Last resort: any free key.
    for ch in {a..z} {A..Z} {0..9}; do
        if [ -z "${USED_KEYS[$ch]-}" ]; then
            USED_KEYS[$ch]="$ch"
            PICKED_KEY="$ch"
            return 0
        fi
    done
    PICKED_KEY='?'
}

# Render the top-level category menu and run the user's choice.
# Supports both arrow-key navigation (Up/Down/Enter) and direct hotkeys.
menu_categories() {
    local choice ids=() labels=() hotkeys=() i cursor=0
    # Reserve global shortcuts so they can't collide with category hotkeys.
    declare -A USED_KEYS=(
        [q]=q [Q]=q [/]='/' [d]=d [D]=D [i]=i [I]=I [?]='?' [+]='+' ['*']='*'
    )
    local PICKED_KEY=""
    while IFS=: read -r id label; do
        ids+=("$id")
        labels+=("$label")
        _menu_pick_hotkey "$label"
        hotkeys+=("$PICKED_KEY")
    done < <(plugin_list_categories)
    local n=${#ids[@]}

    while :; do
        write_header "M A I N - M E N U"
        echo -e "  ${BOLD}Categories${NOC}"
        for i in "${!ids[@]}"; do
            if [ "$i" -eq "$cursor" ]; then
                printf '  %s>%s [%s%s%s]  %s%s%s\n' \
                    "$ORANGE1" "$NOC" \
                    "$ORANGE1" "${hotkeys[i]}" "$NOC" \
                    "$BOLD" "${labels[i]}" "$NOC"
            else
                printf '    [%s%s%s]  %s\n' \
                    "$YELLOW" "${hotkeys[i]}" "$NOC" \
                    "${labels[i]}"
            fi
        done
        echo
        write_legend \
            "[Up/Dn] navigate  [Enter] select  [letter] hotkey  [*] favorites" \
            "[/] search  [d] dialog  [+] install  [i] info  [?] help  [q] quit"
        printf '  %b\n' "$(_header_statusline)"
        echo
        printf '  %s>%s ' "$ORANGE1" "$NOC"
        choice=$(read_key)
        case "$choice" in
            UP)               (( cursor = (cursor - 1 + n) % n )) ;;
            DOWN)             (( cursor = (cursor + 1) % n )) ;;
            ENTER|RIGHT)      menu_tools "${ids[cursor]}" "${labels[cursor]}" ;;
            q|Q|ESC|LEFT)     clear; exit 0 ;;
            '?')              menu_help ;;
            '/')              menu_search ;;
            i|I)              menu_info ;;
            '*')              menu_favorites ;;
            '+')              menu_install_missing ;;
            d|D)              [ -x "$BASH3LPER_ROOT/Bash3lper-dial.sh" ] && \
                                _menu_foreground "$BASH3LPER_ROOT/Bash3lper-dial.sh" ;;
            *)
                for i in "${!hotkeys[@]}"; do
                    if [ "${hotkeys[i]}" = "$choice" ]; then
                        cursor=$i
                        menu_tools "${ids[i]}" "${labels[i]}"
                        break
                    fi
                done
                ;;
        esac
    done
}

# Run "$@" in the foreground with the cursor visible, so tools and prompts
# behave as in a normal shell. Ctrl+C then stops only the running tool (ping,
# watch, tail -f...) instead of killing the whole menu: the parent catches
# SIGINT with a no-op while the child keeps the default action.
_menu_foreground() {
    local saved_int rc
    saved_int=$(trap -p INT)
    trap ':' INT
    tput cnorm 2>/dev/null
    "$@"
    rc=$?
    tput civis 2>/dev/null
    eval "${saved_int:-trap - INT}"
    return $rc
}

# Run an install command after confirmation. Returns 0 on success, 1 on failure
# or skip. The command string is evaluated as-is (requires root for apt etc.).
_menu_install_run() {
    local title="$1" cmd="$2"
    echo
    echo -e "  ${BOLD}-- Installing ${title} --${NOC}"
    echo -e "  ${DIM}\$ ${cmd}${NOC}"
    if eval "$cmd"; then
        echo -e "  ${GREEN}OK${NOC}"
        log_action "install ${title} :: ${cmd}"
        return 0
    else
        echo -e "  ${RED}FAILED${NOC}"
        return 1
    fi
}

# Activate a tool by index. If unavailable, offer to install on the spot.
_menu_tools_activate() {
    local i="$1"
    if [ "${avails[i]}" = "1" ]; then
        clear
        _menu_foreground plugin_run "${files[i]}"
        echo
        pause
        return
    fi
    echo
    echo -e "  ${RED}Not installed.${NOC}"
    case "${installs[i]}" in
        '('*|'')
            echo -e "  ${DIM}No install command available for this tool.${NOC}"
            pause
            return
            ;;
    esac
    echo -e "  Install command: ${YELLOW}${installs[i]}${NOC}"
    printf '  Run install now? [y/N]: '
    local reply
    tput cnorm 2>/dev/null; read -r reply; tput civis 2>/dev/null
    if [ "${reply,,}" = "y" ]; then
        if _menu_foreground _menu_install_run "${titles[i]}" "${installs[i]}"; then
            # Re-check availability after install.
            plugin_parse "${files[i]}"
            if plugin_available; then avails[i]=1; fi
        fi
    fi
    pause
}

# Scan every plugin and offer to install the missing ones (one by one or all).
menu_install_missing() {
    local files=() titles=() installs=() cats=() bests=() id label f
    while IFS=: read -r id label; do
        while IFS= read -r f; do
            plugin_parse "$f"
            if plugin_available; then continue; fi
            case "$PLUG_INSTALL" in '('*|'') continue ;; esac
            files+=("$f")
            titles+=("$PLUG_TITLE")
            installs+=("$PLUG_INSTALL")
            cats+=("$label")
            case "${PLUG_BEST,,}" in yes|true|1) bests+=(1) ;; *) bests+=(0) ;; esac
        done < <(plugin_list "$id")
    done < <(plugin_list_categories)

    write_header "Install missing tools"
    if [ "${#files[@]}" -eq 0 ]; then
        echo -e "  ${GREEN}All tools have their dependencies installed.${NOC}"
        echo
        pause
        return
    fi

    local i
    echo -e "  ${BOLD}${#files[@]} missing tool(s):${NOC}"
    echo
    for i in "${!files[@]}"; do
        local mark="  "
        if [ "${bests[i]}" = "1" ]; then mark="${YELLOW}${BOLD}* ${NOC}"; fi
        printf '   %s%2d)%s %s%s%s%-22s%s %s%-12s%s %s%s%s\n' \
            "$YELLOW" "$((i+1))" "$NOC" \
            "$mark" \
            "${RED}${BOLD}x${NOC} " \
            "$BOLD" "${titles[i]}" "$NOC" \
            "$DIM" "${cats[i]}" "$NOC" \
            "$DIM" "${installs[i]}" "$NOC"
    done
    echo
    echo -e "  ${YELLOW}[a]${NOC} install ALL    ${YELLOW}[1-${#files[@]}]${NOC} install one (Enter to validate)    ${YELLOW}[q]${NOC} back"
    printf '  > '
    local choice
    tput cnorm 2>/dev/null; read -r choice; tput civis 2>/dev/null
    case "$choice" in
        a|A)
            for i in "${!files[@]}"; do
                _menu_foreground _menu_install_run "${titles[i]}" "${installs[i]}" || true
            done
            echo
            pause
            ;;
        ''|q|Q) return ;;
        *)
            if [[ "$choice" =~ ^[0-9]+$ ]] && \
               [ "$choice" -ge 1 ] && [ "$choice" -le "${#files[@]}" ]; then
                local idx=$((choice-1))
                _menu_foreground _menu_install_run "${titles[idx]}" "${installs[idx]}" || true
                echo
                pause
            else
                echo "  invalid selection"; pause
            fi
            ;;
    esac
}

# Render the tool list of one category.
# Arrays are populated as locals so menu_pick_doc can re-read them via nameref.
menu_tools() {
    local cat_id="$1" cat_label="$2"
    local files=() titles=() descs=() avails=() installs=() hotkeys=() cmds=() bests=()
    local f i cursor=0
    declare -A USED_KEYS=( [q]=q [Q]=q [?]='?' )
    local PICKED_KEY=""
    while IFS= read -r f; do
        plugin_parse "$f"
        files+=("$f")
        titles+=("$PLUG_TITLE")
        descs+=("$PLUG_DESC")
        installs+=("$PLUG_INSTALL")
        cmds+=("$PLUG_CMD")
        case "${PLUG_BEST,,}" in yes|true|1) bests+=(1) ;; *) bests+=(0) ;; esac
        if plugin_available; then avails+=(1); else avails+=(0); fi
        _menu_pick_hotkey "$PLUG_TITLE"
        hotkeys+=("$PICKED_KEY")
    done < <(plugin_list "$cat_id")

    if [ "${#files[@]}" -eq 0 ]; then
        write_header "${cat_label^^}"
        echo -e "   ${YELLOW}No tools defined in this category yet.${NOC}"
        echo
        pause
        return
    fi
    local n=${#files[@]}

    while :; do
        write_header "${cat_label^^}"
        # Layout: 2 indent + 2 cursor + 4 "[k] " + 3 mark + 22 title + 1 sep + 2 "$ " +
        # cmd_w + 2 sep + desc_w. cmd is shown FIRST (right of title), desc last.
        local cols desc_w cmd_w used cmd_col_indent
        cols=$(tput cols 2>/dev/null || echo 80)
        used=$((2 + 2 + 4 + 3 + 22 + 1 + 2 + 2))   # everything fixed except cmd_w + desc_w
        cmd_col_indent=$((2 + 2 + 1 + 1 + 1 + 2 + 22 + 1 + 2))   # column where cmd text starts
        if   [ "$cols" -ge 130 ]; then cmd_w=42; desc_w=$(( cols - used - cmd_w ))
        elif [ "$cols" -ge 110 ]; then cmd_w=36; desc_w=$(( cols - used - cmd_w ))
        elif [ "$cols" -ge 90  ]; then cmd_w=28; desc_w=$(( cols - used - cmd_w ))
        elif [ "$cols" -ge 80  ]; then cmd_w=24; desc_w=$(( cols - used - cmd_w ))
        else                            cmd_w=$(( cols - used + 2 )); desc_w=0
        fi
        [ "$desc_w" -lt 8 ] && desc_w=0

        for i in "${!files[@]}"; do
            local cursor_open letter_color desc_text cmd_line1 cmd_line2 cmd_disp pad
            if [ "$i" -eq "$cursor" ]; then
                cursor_open="${ORANGE1}>${NOC} "
                letter_color="$ORANGE1"
            else
                cursor_open="  "
                letter_color="$YELLOW"
            fi
            # Wrap the cmd to two lines if it exceeds cmd_w; break on a space if possible.
            cmd_line1=""
            cmd_line2=""
            if [ -n "${cmds[i]}" ]; then
                if [ "${#cmds[i]}" -le "$cmd_w" ]; then
                    cmd_line1="${cmds[i]}"
                else
                    local cut="${cmds[i]:0:$cmd_w}"
                    if [[ "$cut" == *" "* ]]; then
                        cmd_line1="${cut% *}"
                        cmd_line2="${cmds[i]:${#cmd_line1}}"
                        cmd_line2="${cmd_line2# }"
                    else
                        cmd_line1="$cut"
                        cmd_line2="${cmds[i]:$cmd_w}"
                    fi
                fi
            fi
            # Pad cmd line 1 to cmd_w so the desc column lines up.
            pad=$(( cmd_w - ${#cmd_line1} ))
            [ "$pad" -lt 0 ] && pad=0
            if [ -n "$cmd_line1" ]; then
                cmd_disp="${GREEN}\$ ${cmd_line1}${NOC}$(printf '%*s' "$pad" '')"
            else
                cmd_disp="$(printf '%*s' "$((cmd_w + 2))" '')"   # blank cmd column
            fi
            desc_text=""
            [ "$desc_w" -gt 0 ] && desc_text="${descs[i]:0:$desc_w}"

            # 2-char status column: best="* " (yellow), fav="+ " (cyan).
            # If both, show "*+" with each char in its own color.
            local _b=" " _f=" "
            [ "${bests[i]}" = "1" ] && _b="*"
            fav_is_pinned "${files[i]}" 2>/dev/null && _f="+"
            local best_mark="  "
            if [ "$_b" = "*" ] && [ "$_f" = "+" ]; then
                best_mark="${YELLOW}${BOLD}*${NOC}${BLUE}${BOLD}+${NOC}"
            elif [ "$_b" = "*" ]; then
                best_mark="${YELLOW}${BOLD}*${NOC} "
            elif [ "$_f" = "+" ]; then
                best_mark="${BLUE}${BOLD}+${NOC} "
            fi
            local title_disp="${titles[i]}"
            if [ "${bests[i]}" = "1" ]; then
                title_disp="${BOLD}${title_disp}${NOC}"
            fi
            if [ "${avails[i]}" = "1" ]; then
                printf '  %s[%s%s%s] %s %s%-22s%s %s  %s%s%s\n' \
                    "$cursor_open" \
                    "$letter_color" "${hotkeys[i]}" "$NOC" \
                    "$best_mark" \
                    "$BOLD" "${titles[i]}"  "$NOC" \
                    "$cmd_disp" \
                    "$DIM"  "$desc_text"  "$NOC"
                if [ -n "$cmd_line2" ]; then
                    printf '%*s%s%s%s\n' "$cmd_col_indent" '' \
                        "$GREEN" "$cmd_line2" "$NOC"
                fi
            else
                # Missing: show 'x' + description (same column layout as available
                # tools). The install command is intentionally NOT displayed here
                # - it can be huge (curl|tar pipelines) and would push the row
                # off the side. It still shows up clearly when the user triggers
                # install via [+] or by trying to launch the tool.
                printf '  %s[%s%s%s] %s %s%-22s%s %sx %s %s%s%s\n' \
                    "$cursor_open" \
                    "$letter_color" "${hotkeys[i]}" "$NOC" \
                    "$best_mark" \
                    "$DIM" "${titles[i]}" "$NOC" \
                    "$RED$BOLD" "$NOC" \
                    "$DIM" "${descs[i]:0:$desc_w}" "$NOC"
            fi
        done
        echo
        write_legend \
            "[Up/Dn] navigate  [Enter] launch  [letter] hotkey  [*] pin/unpin" \
            "[?] doc on tool  [Esc/q/Left] back"
        printf '  %b\n' "$(_header_statusline)"
        echo
        printf '  %s>%s ' "$ORANGE1" "$NOC"
        local choice; choice=$(read_key)
        case "$choice" in
            UP)             (( cursor = (cursor - 1 + n) % n )) ;;
            DOWN)           (( cursor = (cursor + 1) % n )) ;;
            ENTER|RIGHT)    _menu_tools_activate "$cursor" ;;
            q|Q|ESC|LEFT)   return ;;
            '*')            fav_toggle "${files[cursor]}" >/dev/null ;;
            '?')            menu_pick_doc files titles hotkeys ;;
            *)
                for i in "${!hotkeys[@]}"; do
                    if [ "${hotkeys[i]}" = "$choice" ]; then
                        cursor=$i
                        _menu_tools_activate "$i"
                        break
                    fi
                done
                ;;
        esac
    done
}

# Flat list of tools coming from any category: used by the favorites menu
# and by search results. Same keys as menu_tools (arrows, hotkeys, Enter
# launches, install on demand, [*] pin/unpin, [?] doc), plus a column with
# the category of each tool.
#   $1 = header, $2 = mode: "favorites" or "search", rest = plugin files.
# Arrays are locals so _menu_tools_activate and menu_pick_doc see them.
_menu_flat_list() {
    local header="$1" mode="$2"; shift 2
    local files=() titles=() descs=() avails=() installs=() hotkeys=() cmds=() bests=() cats=()
    local f cat_id cat_label cursor=0 i
    declare -A USED_KEYS=( [q]=q [Q]=q [?]='?' )
    local PICKED_KEY=""

    # Build a lookup of category-id → pretty label.
    declare -A CAT_LABEL=()
    while IFS=: read -r cat_id cat_label; do CAT_LABEL[$cat_id]="$cat_label"; done < <(plugin_list_categories)

    for f in "$@"; do
        plugin_parse "$f"
        files+=("$f")
        titles+=("$PLUG_TITLE")
        descs+=("$PLUG_DESC")
        installs+=("$PLUG_INSTALL")
        cmds+=("$PLUG_CMD")
        case "${PLUG_BEST,,}" in yes|true|1) bests+=(1) ;; *) bests+=(0) ;; esac
        if plugin_available; then avails+=(1); else avails+=(0); fi
        # Derive the category id from the directory name (drop NN- prefix).
        local cdir; cdir=$(basename "$(dirname "$f")")
        local cid="${cdir#*-}"
        cats+=("${CAT_LABEL[$cid]:-$cid}")
        _menu_pick_hotkey "$PLUG_TITLE"
        hotkeys+=("$PICKED_KEY")
    done

    if [ "${#files[@]}" -eq 0 ]; then
        write_header "$header"
        if [ "$mode" = "favorites" ]; then
            echo -e "  ${YELLOW}No favorites pinned yet.${NOC}"
            echo
            echo -e "  ${DIM}Open any category, move the cursor onto a tool"
            echo -e "  and press [*] to pin it. The menu reappears here.${NOC}"
        else
            echo -e "  ${YELLOW}No match.${NOC}"
        fi
        echo
        pause
        return
    fi
    local n=${#files[@]}

    while :; do
        write_header "$header"

        for i in "${!files[@]}"; do
            local cursor_open letter_color
            if [ "$i" -eq "$cursor" ]; then
                cursor_open="${ORANGE1}>${NOC} "
                letter_color="$ORANGE1"
            else
                cursor_open="  "
                letter_color="$YELLOW"
            fi

            # Same dual-marker (best * / fav +) layout as menu_tools.
            local _b=" " _f=" "
            [ "${bests[i]}" = "1" ] && _b="*"
            if [ "$mode" = "favorites" ] || fav_is_pinned "${files[i]}" 2>/dev/null; then
                _f="+"
            fi
            local mark="  "
            if [ "$_b" = "*" ] && [ "$_f" = "+" ]; then
                mark="${YELLOW}${BOLD}*${NOC}${BLUE}${BOLD}+${NOC}"
            elif [ "$_b" = "*" ]; then
                mark="${YELLOW}${BOLD}*${NOC} "
            elif [ "$_f" = "+" ]; then
                mark="${BLUE}${BOLD}+${NOC} "
            fi

            if [ "${avails[i]}" = "1" ]; then
                printf '  %s[%s%s%s] %s %s%-22s%s %s%-14s%s  %s%s%s\n' \
                    "$cursor_open" \
                    "$letter_color" "${hotkeys[i]}" "$NOC" \
                    "$mark" \
                    "$BOLD" "${titles[i]}" "$NOC" \
                    "$DIM" "${cats[i]}" "$NOC" \
                    "$DIM" "${descs[i]}" "$NOC"
            else
                printf '  %s[%s%s%s] %s %s%-22s%s %sx%s %s%-14s%s  %s%s%s\n' \
                    "$cursor_open" \
                    "$letter_color" "${hotkeys[i]}" "$NOC" \
                    "$mark" \
                    "$DIM" "${titles[i]}" "$NOC" \
                    "$RED$BOLD" "$NOC" \
                    "$DIM" "${cats[i]}" "$NOC" \
                    "$DIM" "${descs[i]}" "$NOC"
            fi
        done
        echo
        local pin_hint="[*] pin/unpin"
        [ "$mode" = "favorites" ] && pin_hint="[*] unpin"
        write_legend \
            "[Up/Dn] navigate  [Enter] launch  [letter] hotkey  ${pin_hint}" \
            "[?] doc on tool  [Esc/q/Left] back"
        echo
        printf '  %s>%s ' "$ORANGE1" "$NOC"
        local choice; choice=$(read_key)
        case "$choice" in
            UP)             (( cursor = (cursor - 1 + n) % n )) ;;
            DOWN)           (( cursor = (cursor + 1) % n )) ;;
            ENTER|RIGHT)    _menu_tools_activate "$cursor" ;;
            q|Q|ESC|LEFT)   return ;;
            '*')
                fav_toggle "${files[cursor]}" >/dev/null
                if [ "$mode" = "favorites" ]; then
                    # The unpinned entry just disappeared: rebuild the list.
                    menu_favorites; return
                fi
                ;;
            '?')            menu_pick_doc files titles hotkeys ;;
            *)
                for i in "${!hotkeys[@]}"; do
                    if [ "${hotkeys[i]}" = "$choice" ]; then
                        cursor=$i
                        _menu_tools_activate "$i"
                        break
                    fi
                done
                ;;
        esac
    done
}

# Favorites menu: every pinned plugin, whatever its category.
menu_favorites() {
    local favs=()
    mapfile -t favs < <(fav_list)
    _menu_flat_list "FAVORITES" favorites "${favs[@]}"
}

# Ask for a hotkey, then show that tool's mini-doc.
# Args are *names* of arrays already populated by the caller (namerefs).
menu_pick_doc() {
    local -n _files=$1 _titles=$2 _hotkeys=$3
    printf '  Doc for which tool? '
    local k; k=$(read_key)
    local i
    for i in "${!_hotkeys[@]}"; do
        if [ "${_hotkeys[i]}" = "$k" ]; then
            plugin_parse "${_files[i]}"
            menu_show_doc
            return
        fi
    done
}

menu_show_doc() {
    write_header "${PLUG_TITLE^^}"
    echo -e "   ${BOLD}${PLUG_TITLE}${NOC}  ${DIM}${PLUG_DESC}${NOC}"
    [ -n "$PLUG_TAGS" ] && echo -e "   ${DIM}tags: ${PLUG_TAGS}${NOC}"
    case "${PLUG_BEST,,}" in
        yes|true|1) echo -e "   ${YELLOW}${BOLD}* recommended default${NOC}" ;;
    esac
    [ -n "$PLUG_REQUIRES" ] && {
        if plugin_available; then
            echo -e "   ${GREEN}[OK] available${NOC}  ${DIM}(${PLUG_REQUIRES})${NOC}"
        else
            echo -e "   ${RED}${BOLD}[x] missing${NOC}     ${DIM}(${PLUG_REQUIRES})${NOC}  install: ${YELLOW}${PLUG_INSTALL}${NOC}"
        fi
    }
    echo
    if [ -n "$PLUG_DOC" ]; then
        echo -e "${BOLD}  Documentation${NOC}"
        printf '%s\n' "$PLUG_DOC" | sed 's/^/    /'
    fi
    if [ -n "$PLUG_EXAMPLES" ]; then
        echo -e "${BOLD}  Examples${NOC}"
        printf '%s\n' "$PLUG_EXAMPLES" | sed 's/^/    /'
    fi
    echo
    pause
}

# Search tools across all categories, then show the hits as a list the
# user can launch from (same keys as the favorites menu).
# Plain text, case-insensitive (grep -F: "(" or "*" cannot break it); looks
# at title, description, tags and the command shown in the menu.
menu_search() {
    local term id label f hits=()
    printf '  Search: '
    tput cnorm 2>/dev/null; read -r term; tput civis 2>/dev/null
    [ -z "$term" ] && return
    while IFS=: read -r id label; do
        while IFS= read -r f; do
            plugin_parse "$f"
            if grep -iqF -- "$term" <<<"$PLUG_TITLE $PLUG_DESC $PLUG_TAGS $PLUG_CMD"; then
                hits+=("$f")
            fi
        done < <(plugin_list "$id")
    done < <(plugin_list_categories)
    _menu_flat_list "Search: $term" search "${hits[@]}"
}

menu_info() {
    write_header "Info"
    local iface override="(auto-detected)"
    iface=$(detect_iface)
    [ -n "${BASH3LPER_IFACE-}" ] && override="(forced via BASH3LPER_IFACE)"

    local banner_state
    if banner_enabled; then banner_state="enabled"
    elif [ "${BASH3LPER_NO_BANNER:-0}" = "1" ]; then banner_state="disabled (BASH3LPER_NO_BANNER=1)"
    else banner_state="disabled (terminal too small)"
    fi

    local cat_count tool_count
    cat_count=$(plugin_list_categories | wc -l)
    tool_count=$(find "$BASH3LPER_TOOLS_DIR" -mindepth 2 -maxdepth 2 -type f -name '*.sh' 2>/dev/null | wc -l)

    echo -e "${BOLD}  Script${NOC}"
    printf '    Version       : %s\n' "$BASH3LPER_VERSION"
    printf '    Bash          : %s\n' "$BASH_VERSION"
    printf '    User          : %s (uid=%s)\n' "$(id -un)" "$(id -u)"
    printf '    Hostname      : %s\n' "$(hostname -s 2>/dev/null)"
    echo
    echo -e "${BOLD}  Paths${NOC}"
    printf '    Project root  : %s\n' "$BASH3LPER_ROOT"
    printf '    Library       : %s\n' "$BASH3LPER_LIB_DIR"
    printf '    Plugins       : %s\n' "$BASH3LPER_TOOLS_DIR"
    printf '    Config file   : %s\n' "$BASH3LPER_CONFIG_FILE"
    printf '    History       : %s\n' "${BASH3LPER_HISTORY_DIR:-$HOME/.bash3lper}/history.log"
    printf '    Generated doc : %s\n' "$BASH3LPER_ROOT/docs/tools/INDEX.md"
    echo
    echo -e "${BOLD}  Runtime${NOC}"
    printf '    Network iface : %s %s%s%s\n' "$iface" "$DIM" "$override" "$NOC"
    printf '    ASCII banner  : %s\n' "$banner_state"
    printf '    Plugins loaded: %s tools across %s categories\n' "$tool_count" "$cat_count"
    echo
    echo -e "${BOLD}  Override-able env vars${NOC}"
    printf '    %sBASH3LPER_IFACE%s        force network interface\n' "$YELLOW" "$NOC"
    printf '    %sBASH3LPER_PING_HOSTS%s   space-separated hosts for ping tools\n' "$YELLOW" "$NOC"
    printf '    %sBASH3LPER_NO_BANNER%s    set to 1 to skip the ASCII banner\n' "$YELLOW" "$NOC"
    printf '    %sBASH3LPER_HISTORY_DIR%s  alternate path for history.log\n' "$YELLOW" "$NOC"
    printf '    %sNO_COLOR%s               set to 1 for monochrome output\n' "$YELLOW" "$NOC"
    echo
    echo -e "  ${DIM}Edit ${BASH3LPER_CONFIG_FILE} to persist overrides.${NOC}"
    echo
    pause
}

menu_help() {
    write_header "Help"
    cat <<EOF
   Bash3lper ${BASH3LPER_VERSION}

   - Press the highlighted letter to launch a tool or open a category.
   - In a category list, press [?] then a letter to read the tool doc.
   - [/]  search all tools (name, description, tags, command),
          then launch, pin or read the doc right from the results
   - [d]  open the dialog (whiptail) front-end
   - [q]  quit (Esc also works most places)

   Configuration: ~/.config/bash3lper/config
   History:       ~/.bash3lper/history.log
   Plugins:       tools.d/<NN-category>/<NN-name>.sh
EOF
    echo
    pause
}

export -f menu_categories menu_tools menu_pick_doc menu_show_doc \
          menu_search menu_help menu_info menu_install_missing \
          _menu_install_run _menu_tools_activate _menu_foreground \
          menu_favorites _menu_flat_list
