#!/usr/bin/env bash
# bashelper_grant-sudo.sh — grant/revoke a user the right to run
# bash3lper via sudo (without password by default).
#
# Drops a single rule file in /etc/sudoers.d/, validates with `visudo -c`
# before installing, and uses 0440 perms (mandatory for sudoers.d).
#
# Usage (as root):
#   bashelper_grant-sudo.sh                       # interactive
#   bashelper_grant-sudo.sh add <user>            # grant (NOPASSWD)
#   bashelper_grant-sudo.sh add <user> --ask      # grant (require password)
#   bashelper_grant-sudo.sh del <user>            # revoke
#   bashelper_grant-sudo.sh list                  # list current grants

set -u -o pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASH3LPER_ROOT="${BASH3LPER_ROOT:-$(cd "${SCRIPT_DIR}/.." && pwd)}"
BIN="${BASH3LPER_ROOT}/bash3lper"
SUDOERS_DIR="/etc/sudoers.d"

# colors (TTY only)
if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
    C_RST=$'\e[0m'; C_DIM=$'\e[2m'; C_BOLD=$'\e[1m'
    C_HDR=$'\e[1;38;5;208m'; C_KEY=$'\e[38;5;39m'; C_VAL=$'\e[38;5;255m'
    C_OK=$'\e[38;5;46m'; C_BAD=$'\e[38;5;196m'; C_WARN=$'\e[38;5;226m'
    C_HR=$'\e[38;5;240m'
else
    C_RST=""; C_DIM=""; C_BOLD=""; C_HDR=""; C_KEY=""; C_VAL=""
    C_OK=""; C_BAD=""; C_WARN=""; C_HR=""
fi

LINE="$(printf '%64s' '' | tr ' ' '─')"
hr()  { printf "${C_HR}%s${C_RST}\n" "$LINE"; }
hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }
ok()  { printf "  ${C_OK}✓${C_RST} %s\n" "$1"; }
ko()  { printf "  ${C_BAD}✗${C_RST} %s\n" "$1" >&2; }
warn(){ printf "  ${C_WARN}⚠${C_RST} %s\n" "$1"; }

require_root() {
    if [ "${EUID:-$(id -u)}" -ne 0 ]; then
        ko "must run as root (try: sudo $0 …)"
        exit 1
    fi
}

require_user() {
    local u="$1"
    if ! id -u -- "$u" >/dev/null 2>&1; then
        ko "user '$u' does not exist"
        exit 2
    fi
}

rule_path() { printf "%s/bash3lper-%s" "$SUDOERS_DIR" "$1"; }

write_rule() {
    local user="$1" pwflag="$2"            # pwflag = NOPASSWD: or ""
    local file; file="$(rule_path "$user")"
    local tmp; tmp="$(mktemp)"
    {
        echo "# Bash3lper sudoers rule"
        echo "# Generated $(date -Iseconds) — managed by bashelper_grant-sudo.sh"
        echo "# Removing this file revokes the grant."
        printf '%s ALL=(root) %s%s\n' "$user" "$pwflag" "$BIN"
    } > "$tmp"

    local out
    if ! out=$(visudo -cf "$tmp" 2>&1); then
        ko "syntax check failed for the new rule — aborting, no change made"
        printf "%s\n" "$out" | sed "s/^/      ${C_DIM}/; s/$/${C_RST}/" >&2
        rm -f "$tmp"
        return 1
    fi
    install -m 0440 -o root -g root "$tmp" "$file"
    rm -f "$tmp"

    if ! out=$(visudo -c 2>&1); then
        rm -f "$file"
        ko "global sudoers became invalid — change rolled back"
        printf "${C_DIM}      visudo -c said:${C_RST}\n" >&2
        printf "%s\n" "$out" | sed "s/^/      ${C_DIM}/; s/$/${C_RST}/" >&2
        printf "${C_DIM}      → another file in /etc/sudoers.d/ is already broken (not our rule).${C_RST}\n" >&2
        printf "${C_DIM}      → fix or remove it, then re-run this command.${C_RST}\n" >&2
        return 1
    fi
    ok "installed: $file"
    [ -z "$pwflag" ] && warn "rule requires a password on each run"
    [ -n "$pwflag" ] && ok  "NOPASSWD enabled (no password required)"
    return 0
}

cmd_add() {
    local user="${1:-}" askpw="${2:-}"
    [ -z "$user" ] && { read -rp "Username to grant: " user; }
    require_user "$user"
    [ ! -x "$BIN" ] && { ko "bash3lper binary not found or not executable: $BIN"; exit 3; }
    local pw="NOPASSWD:" mode_str="NOPASSWD (no password)"
    if [ "$askpw" = "--ask" ]; then
        pw=""
        mode_str="password required"
    fi
    hdr "🔐  Grant sudo on bash3lper"
    printf "  ${C_KEY}%-10s${C_RST} ${C_VAL}%s${C_RST}\n" "User"   "$user"
    printf "  ${C_KEY}%-10s${C_RST} ${C_VAL}%s${C_RST}\n" "Binary" "$BIN"
    printf "  ${C_KEY}%-10s${C_RST} ${C_VAL}%s${C_RST}\n" "Mode"   "$mode_str"
    if write_rule "$user" "$pw"; then
        echo
        ok "user '$user' can now run:  ${C_BOLD}sudo $BIN${C_RST}"
    else
        echo
        ko "no grant was installed for '$user'"
        return 1
    fi
}

cmd_del() {
    local user="${1:-}"
    [ -z "$user" ] && { read -rp "Username to revoke: " user; }
    local file; file="$(rule_path "$user")"
    hdr "🚫  Revoke sudo on bash3lper"
    if [ -e "$file" ]; then
        rm -f "$file"
        ok "removed $file"
    else
        warn "no rule for '$user' (file not found: $file)"
    fi
}

cmd_list() {
    hdr "📜  Current Bash3lper sudo grants"
    shopt -s nullglob
    local files=("$SUDOERS_DIR"/bash3lper-*)
    if [ ${#files[@]} -eq 0 ]; then
        printf "  ${C_DIM}no grants installed${C_RST}\n"
        return
    fi
    printf "  ${C_KEY}%-16s %-10s %s${C_RST}\n" "USER" "MODE" "FILE"
    local f base user mode
    for f in "${files[@]}"; do
        base="$(basename "$f")"
        user="${base#bash3lper-}"
        if grep -q "NOPASSWD" "$f" 2>/dev/null; then
            mode="NOPASSWD"
        else
            mode="ASKPW"
        fi
        printf "  ${C_VAL}%-16s${C_RST} %-10s ${C_DIM}%s${C_RST}\n" "$user" "$mode" "$f"
    done
}

usage() {
    cat <<EOF
${C_BOLD}bashelper_grant-sudo.sh${C_RST} — manage sudo access for Bash3lper

Usage (run as root):
  $0 add <user> [--ask]   grant sudo on $BIN  (default = NOPASSWD)
  $0 del <user>           revoke
  $0 list                 list current grants
  $0                      interactive menu
EOF
}

interactive() {
    hdr "🛡  Bash3lper sudo access manager"
    printf "  ${C_KEY}1${C_RST}) add user      (grant sudo)\n"
    printf "  ${C_KEY}2${C_RST}) remove user   (revoke)\n"
    printf "  ${C_KEY}3${C_RST}) list grants\n"
    printf "  ${C_KEY}q${C_RST}) quit\n"
    hr
    local c; read -rp "  choice: " c
    case "$c" in
        1) read -rp "  username: " u
           read -rp "  require password? [y/N] " p
           [[ "$p" =~ ^[yY]$ ]] && cmd_add "$u" --ask || cmd_add "$u" ;;
        2) read -rp "  username: " u; cmd_del "$u" ;;
        3) cmd_list ;;
        ''|q|Q) : ;;
        *) ko "unknown choice: $c"; return 1 ;;
    esac
}

require_root

case "${1:-}" in
    add)  shift; cmd_add "$@" ;;
    del|remove|rm) shift; cmd_del "$@" ;;
    list|ls) cmd_list ;;
    -h|--help) usage ;;
    '')   interactive ;;
    *)    ko "unknown command: $1"; usage; exit 2 ;;
esac
