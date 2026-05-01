#!/usr/bin/env bash
# ui.sh - header, banner, pause and single-key input.

BASH3LPER_BANNER_MIN_COLS=70
BASH3LPER_BANNER_MIN_LINES=20

write_banner() {
    cat <<-'EOFB'

	         ____            _     ____  _
	        |  _ \          | |   |___ \| |
	        | |_) | __ _ ___| |__   __) | |_ __   ___ _ __
	        |  _ < / _` / __| '_ \ |__ <| | '_ \ / _ \ '__|
	        | |_) | (_| \__ \ | | |___) | | |_) |  __/ |
	        |____/ \__,_|___/_| |_|____/|_| .__/ \___|_|
	                                      | |
	                                      |_|
	EOFB
}

# Whether the banner should be shown given env, terminal size and config.
banner_enabled() {
    [ "${BASH3LPER_NO_BANNER:-0}" = "1" ] && return 1
    [ -t 1 ] || return 1
    local cols lines
    cols=$(tput cols 2>/dev/null || echo 80)
    lines=$(tput lines 2>/dev/null || echo 24)
    [ "$cols"  -ge "$BASH3LPER_BANNER_MIN_COLS"  ] || return 1
    [ "$lines" -ge "$BASH3LPER_BANNER_MIN_LINES" ] || return 1
    return 0
}

# Build the user/date status line (printed above the subtitle).
_header_statusline() {
    local who tag now
    who=$(id -un 2>/dev/null || echo unknown)
    now=$(date '+%Y-%m-%d %H:%M:%S')
    if [ "${EUID:-$(id -u)}" -eq 0 ]; then
        # Already root; if we got here through sudo, show the original user.
        if [ -n "${SUDO_USER-}" ] && [ "$SUDO_USER" != "root" ]; then
            tag="[${RED}${BOLD}ROOT${NOC}] ${DIM}(sudo from ${SUDO_USER})${NOC}"
        else
            tag="[${RED}${BOLD}ROOT${NOC}]"
        fi
    else
        tag="[${GREEN}USER${NOC}] ${who}"
    fi
    printf '%b %s' "$tag" "$now"
}

# Render the screen header.
# $1 = subtitle (eg "MAIN MENU", "Network monitoring")
write_header() {
    local subtitle="${1-}"
    tput clear 2>/dev/null || clear
    if banner_enabled; then
        tput cup 0 16 2>/dev/null
        printf '%s' "$BLUE"
        write_banner
        printf '%s' "$NOC"
        tput cup 7 12 2>/dev/null
        printf '%s Ｂａｓｈ３ｌｐｅｒ%s' "$YELLOW" "$NOC"
        tput cup 7 42 2>/dev/null
        printf '%s %s%s' "$YELLOW" "$BASH3LPER_VERSION" "$NOC"
        tput cup 11 4 2>/dev/null
    else
        printf '\n%sBash3lper %s%s\n\n' "$BOLD" "$BASH3LPER_VERSION" "$NOC"
    fi
    if [ -n "$subtitle" ]; then
        printf '%s%s  %s  %s\n' "$REV" "$YELLOW" "$subtitle" "$NOC"
    fi
    echo
}

pause() {
    local msg="${1:-Press any key to continue...}"
    printf '%s%s%s' "$YELLOW" "$msg" "$NOC"
    # Single keystroke (no Enter needed). Eats arrow-key escape sequences too,
    # so ↑↓←→ also dismiss the prompt - same dynamic as the menu.
    if [ -t 0 ]; then
        local k rest
        IFS= read -rsn1 k
        if [ "$k" = $'\x1b' ]; then
            # CSI sequence (arrow / function key): drain it without echoing.
            read -rsn2 -t 0.05 rest 2>/dev/null || true
        fi
    else
        read -r _ 2>/dev/null || true
    fi
    printf '\n'
}

# Read a single key without requiring Enter. Returns the key on stdout.
# Special keys are normalized to: UP DOWN LEFT RIGHT ESC ENTER BACKSPACE TAB
read_key() {
    local k rest
    IFS= read -rsn1 k || return 1
    case "$k" in
        $'\x1b')
            # Escape sequence - try to read the rest with a short timeout.
            if IFS= read -rsn2 -t 0.05 rest 2>/dev/null; then
                case "$rest" in
                    '[A') echo UP ;;
                    '[B') echo DOWN ;;
                    '[C') echo RIGHT ;;
                    '[D') echo LEFT ;;
                    *)    echo ESC ;;
                esac
            else
                echo ESC
            fi
            ;;
        $'\n'|'')      echo ENTER ;;
        $'\x7f')       echo BACKSPACE ;;
        $'\t')         echo TAB ;;
        *)             printf '%s' "$k" ;;
    esac
}

# Highlight `[xxx]` tokens in bold inside a legend chunk (brackets stay dim,
# only the inner text becomes bold). Layout decisions still use the plain-text
# length, so colors don't affect width math.
_legend_render() {
    local s="$1" out="" rest token
    rest="$s"
    while [[ "$rest" == *'['*']'* ]]; do
        out+="${DIM}${rest%%[*}["
        rest="${rest#*[}"
        token="${rest%%]*}"
        out+="${NOC}${BOLD}${token}${NOC}${DIM}]"
        rest="${rest#*]}"
    done
    out+="${rest}${NOC}"
    printf '%s' "$out"
}

# Print a legend made of multiple chunks. Joined onto a single line with " | "
# if it all fits on the terminal width, otherwise printed one chunk per line.
# `[xxx]` markers inside each chunk are highlighted automatically.
write_legend() {
    local chunks=("$@") cols sep=" | " plain c
    cols=$(tput cols 2>/dev/null || echo 80)
    plain=""
    for c in "${chunks[@]}"; do
        [ -n "$plain" ] && plain="${plain}${sep}"
        plain="${plain}${c}"
    done
    if [ "${#plain}" -le $((cols - 2)) ]; then
        local joined=""
        for c in "${chunks[@]}"; do
            [ -n "$joined" ] && joined="${joined}${DIM}${sep}${NOC}"
            joined="${joined}$(_legend_render "$c")"
        done
        printf '  %b\n' "$joined"
    else
        for c in "${chunks[@]}"; do
            printf '  %b\n' "$(_legend_render "$c")"
        done
    fi
}

# Echo a command (in green, with "$" prompt), draw a separator, run it via
# eval, draw the separator again, and echo the command a second time at the
# bottom. Use this in plugins that build their command from user input so the
# operator can see (and copy) the exact invocation that produced the output.
#
# Example:
#   run_traced "ping -c 4 ${target@Q}"
#   run_traced "figlet -d ${dir@Q} -f ${font@Q} ${text@Q} | lolcat"
run_traced() {
    local cmd_str="$*"
    local cols sep
    cols=$(tput cols 2>/dev/null || echo 60)
    sep=$(printf '%*s' "$cols" '' | tr ' ' '-')
    printf '\n%s$ %s%s\n' "$GREEN" "$cmd_str" "$NOC"
    printf '%s%s%s\n' "$DIM" "$sep" "$NOC"
    eval "$cmd_str"
    local rc=$?
    printf '%s%s%s\n' "$DIM" "$sep" "$NOC"
    return $rc
}

export -f write_banner banner_enabled write_header pause read_key \
          _header_statusline write_legend run_traced
