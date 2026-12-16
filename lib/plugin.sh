#!/usr/bin/env bash
# plugin.sh - discover and parse tools.d/<category>/<id>.sh plugins.
#
# Plugin file format:
#   #!/usr/bin/env bash
#   # title:    Short name shown in menus
#   # desc:     One-line description
#   # requires: cmd1 cmd2          # optional, space-separated
#   # install:  apt install foo    # optional command suggestion
#   # tags:     a,b,c              # optional
#   # best:     yes                # optional, marks recommended default of its category
#   # doc: |                       # optional, multi-line until next non-indented line
#   #   Free-form mini documentation.
#   #   Multiple lines OK (each comment line stripped of leading "# ").
#   # examples:                    # optional, lines starting with two spaces
#   #   cmd --flag                 # one example per indented line
#   run() { ... }                  # mandatory: the action to launch
#
# Categories are inferred from the directory name: NN-name → "name", with
# NN controlling sort order.

BASH3LPER_TOOLS_DIR="${BASH3LPER_ROOT}/tools.d"

# Pretty labels per category id. Anything not listed here falls back to the
# directory name with the first letter uppercased.
declare -gA BASH3LPER_CATEGORY_LABELS=(
    [system]="System"
    [monitoring]="Monitoring"
    [network]="Network"
    [netdiag]="Network diag"
    [disk]="Disk"
    [logs]="Logs"
    [security]="Security"
    [packages]="Packages"
    [cron]="Cron"
    [files]="File managers"
    [hardening]="Hardening (CVE mitigations)"
    [backup]="Backup & sync"
    [audit]="Audit & scan"
    [systemd]="systemd"
    [textfiles]="Text & Files"
    [help]="Help"
    [benchmark]="Benchmark"
    [ai]="AI (LLM)"
    [setup]="Bash3lper setup"
    [misc]="Misc"
)

# Strip leading and trailing whitespace.
_plug_trim() {
    local s="$1"
    s="${s#"${s%%[![:space:]]*}"}"
    s="${s%"${s##*[![:space:]]}"}"
    printf '%s' "$s"
}

# List categories in display order. Echoes "id:label" lines.
plugin_list_categories() {
    local d name id label
    while IFS= read -r d; do
        name="$(basename "$d")"
        id="${name#*-}"           # drop NN- prefix
        if [ -n "${BASH3LPER_CATEGORY_LABELS[$id]-}" ]; then
            label="${BASH3LPER_CATEGORY_LABELS[$id]}"
        else
            label="${id^}"          # capitalize first letter
            label="${label//-/ }"
        fi
        echo "${id}:${label}"
    done < <(find "$BASH3LPER_TOOLS_DIR" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort)
}

# Resolve a category id back to its directory.
plugin_category_dir() {
    local id="$1" d
    for d in "$BASH3LPER_TOOLS_DIR"/*"-$id"; do
        [ -d "$d" ] && { echo "$d"; return 0; }
    done
    return 1
}

# List plugin file paths in a category, sorted by NN- prefix.
plugin_list() {
    local cat_dir
    cat_dir="$(plugin_category_dir "$1")" || return 1
    find "$cat_dir" -maxdepth 1 -type f -name '*.sh' 2>/dev/null | sort
}

# Parse one plugin file.
# Populates: PLUG_TITLE, PLUG_DESC, PLUG_REQUIRES, PLUG_INSTALL, PLUG_TAGS,
#            PLUG_DOC (multi-line), PLUG_EXAMPLES (multi-line), PLUG_FILE.
plugin_parse() {
    local file="$1"
    PLUG_FILE="$file"
    PLUG_TITLE=""; PLUG_DESC=""; PLUG_REQUIRES=""; PLUG_INSTALL=""
    PLUG_TAGS=""; PLUG_DOC=""; PLUG_EXAMPLES=""; PLUG_CMD=""; PLUG_BEST=""
    local mode="" line stripped val
    while IFS= read -r line; do
        # Stop scanning at the first non-comment line - the rest is bash code.
        case "$line" in
            \#*) ;;
            '') continue ;;
            *) break ;;
        esac
        stripped="${line#\#}"
        stripped="${stripped# }"
        case "$mode" in
            doc)
                case "$stripped" in
                    title:*|desc:*|requires:*|install:*|tags:*|doc:*|examples:*|cmd:*|best:*)
                        mode=""
                        ;;
                    *)
                        PLUG_DOC+="${stripped}"$'\n'
                        continue
                        ;;
                esac
                ;;
            examples)
                case "$stripped" in
                    title:*|desc:*|requires:*|install:*|tags:*|doc:*|examples:*|cmd:*|best:*)
                        mode=""
                        ;;
                    *)
                        PLUG_EXAMPLES+="${stripped}"$'\n'
                        continue
                        ;;
                esac
                ;;
        esac
        case "$stripped" in
            title:*)    val="${stripped#title:}";    PLUG_TITLE="$(_plug_trim "$val")"    ;;
            desc:*)     val="${stripped#desc:}";     PLUG_DESC="$(_plug_trim "$val")"     ;;
            requires:*) val="${stripped#requires:}"
                        val="${val%%[[:space:]]#*}"   # allow "cmd   # note"
                        PLUG_REQUIRES="$(_plug_trim "$val")" ;;
            install:*)  val="${stripped#install:}";  PLUG_INSTALL="$(_plug_trim "$val")"  ;;
            tags:*)     val="${stripped#tags:}";     PLUG_TAGS="$(_plug_trim "$val")"     ;;
            cmd:*)      val="${stripped#cmd:}";      PLUG_CMD="$(_plug_trim "$val")"      ;;
            best:*)     val="${stripped#best:}";     PLUG_BEST="$(_plug_trim "$val")"     ;;
            doc:*)      mode="doc" ;;
            examples:*) mode="examples" ;;
        esac
    done < "$file"

    # Auto-derive PLUG_CMD if not explicitly set.
    if [ -z "$PLUG_CMD" ]; then
        if [ -n "$PLUG_EXAMPLES" ]; then
            # First non-blank, non-comment line of the examples block.
            PLUG_CMD=$(printf '%s' "$PLUG_EXAMPLES" \
                | awk 'NF && !/^[[:space:]]*#/ {sub(/^[[:space:]]+/,""); print; exit}')
        fi
        [ -z "$PLUG_CMD" ] && PLUG_CMD="$PLUG_REQUIRES"
    fi
    # Strip a trailing inline shell-style comment ("cmd args  # explanation").
    PLUG_CMD=$(printf '%s' "$PLUG_CMD" | sed -E 's/[[:space:]]+#.*$//')
    PLUG_CMD="${PLUG_CMD%"${PLUG_CMD##*[![:space:]]}"}"
    # Default title from filename if missing.
    if [ -z "$PLUG_TITLE" ]; then
        PLUG_TITLE="$(basename "$file" .sh)"
        PLUG_TITLE="${PLUG_TITLE#[0-9]*-}"
    fi
}

# True if every command listed in PLUG_REQUIRES is on PATH.
plugin_available() {
    local req
    [ -z "$PLUG_REQUIRES" ] && return 0
    for req in $PLUG_REQUIRES; do
        has_cmd "$req" || return 1
    done
    return 0
}

# Run the plugin in a subshell so it can't pollute our state. Sources the
# plugin then calls its `run` function.
# We re-source colors/system/ui inside the subshell so plugins are guaranteed
# to find helpers like run_traced, detect_iface, log_action - even if the
# launching environment dropped exported bash functions (sudo with
# `Defaults env_reset` strips BASH_FUNC_*, for instance).
plugin_run() {
    local file="$1"
    (
        local lib
        for lib in colors.sh system.sh ui.sh; do
            # shellcheck disable=SC1090
            [ -r "${BASH3LPER_LIB_DIR}/${lib}" ] && source "${BASH3LPER_LIB_DIR}/${lib}"
        done
        # shellcheck disable=SC1090
        source "$file"
        if declare -F run >/dev/null; then
            log_action "run $file"
            run
        else
            echo "Plugin $file has no run() function." >&2
            return 2
        fi
    )
}

export -f plugin_list_categories plugin_category_dir plugin_list \
          plugin_parse plugin_available plugin_run
