#!/usr/bin/env bash
# title:    Who is online
# desc:     Currently logged-in users (TTY, login time, source, idle, cmd)
# requires: who
# install:  (built-in)
# tags:     system,users,session
# doc: |
#   Combines `who -H` (TTY, login time, source IP) with `w` (idle + current
#   command) into a single colorized table.
# examples:
#   who -H                # with column headers
#   who -a                # everything (including boot time)
#   w                     # who + what each user is doing
#   loginctl list-sessions

run() {
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'
        C_KEY=$'\e[38;5;39m'
        C_VAL=$'\e[38;5;255m'
        C_HR=$'\e[38;5;240m'
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""
    fi
    local LINE; LINE="$(printf '%64s' '' | tr ' ' '─')"
    _hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    local total
    total=$(who | wc -l)

    _hdr "👥  Active sessions ($total)"
    if [ "$total" -eq 0 ]; then
        printf "  ${C_DIM}no user is logged in${C_RST}\n"
    else
        if command -v w >/dev/null 2>&1; then
            printf "  ${C_KEY}%-12s %-9s %-19s %-7s %-7s %s${C_RST}\n" \
                   "USER" "TTY" "FROM" "LOGIN@" "IDLE" "WHAT"
            w -h 2>/dev/null | awk -v v="$C_VAL" -v r="$C_RST" '
                {
                    user=$1; tty=$2; from=$3; login=$4; idle=$5
                    what=""
                    for (i=8;i<=NF;i++) what=what (i==8?"":" ") $i
                    if (length(from) > 19) from=substr(from,1,16) "..."
                    printf "  %s%-12s %-9s %-19s %-7s %-7s %s%s\n", v, user, tty, from, login, idle, what, r
                }'
        else
            printf "  ${C_KEY}%-12s %-9s %-19s %s${C_RST}\n" "USER" "TTY" "FROM" "LOGIN@"
            who | awk -v v="$C_VAL" -v r="$C_RST" '
                {
                    from=""; if (NF >= 5) from=$5
                    gsub(/[()]/,"",from)
                    printf "  %s%-12s %-9s %-19s %s %s%s\n", v, $1, $2, from, $3, $4, r
                }'
        fi
    fi

    _hdr "🪪  Current shell"
    printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "Whoami"  "$(whoami)"
    printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "TTY"     "$(tty 2>/dev/null || echo n/a)"
    printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "Display" "${DISPLAY:-n/a}"
    printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "SSH"     "${SSH_CONNECTION:-(local session)}"

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
