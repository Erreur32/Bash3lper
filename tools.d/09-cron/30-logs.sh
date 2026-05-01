#!/usr/bin/env bash
# title:    Cron logs (recent runs)
# desc:     Last cron job executions from journalctl / syslog
# requires: journalctl
# install:  apt install systemd
# tags:     cron,logs,journal,audit,debug
# doc: |
#   Pulls the last cron-related entries:
#     • journalctl -u cron --since '1 day ago' (preferred)
#     • fallback to /var/log/syslog or /var/log/cron.log
#   Job invocations (CMD ...) are highlighted in green; errors red; auth dim.
# examples:
#   journalctl -u cron --since today
#   journalctl -u cron -f                 # follow live
#   grep CRON /var/log/syslog | tail -50
#   grep CRON /var/log/syslog | grep -v '^.*\(CMD\|session\)'

run() {
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR C_OK C_BAD C_WARN
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'
        C_KEY=$'\e[38;5;39m'
        C_VAL=$'\e[38;5;255m'
        C_HR=$'\e[38;5;240m'
        C_OK=$'\e[38;5;46m'
        C_BAD=$'\e[38;5;196m'
        C_WARN=$'\e[38;5;226m'
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""
        C_OK=""; C_BAD=""; C_WARN=""
    fi
    local LINE; LINE="$(printf '%72s' '' | tr ' ' '─')"
    _hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    local since="${BASH3LPER_CRON_SINCE:-1 day ago}"
    local n="${BASH3LPER_CRON_N:-60}"

    _colorize() {
        awk -v ok="$C_OK" -v bad="$C_BAD" -v warn="$C_WARN" -v d="$C_DIM" -v r="$C_RST" '
            /CRON.* (FAIL|ERROR|error)/   { printf "  %s%s%s\n", bad,  $0, r; next }
            /CRON.*\(CMD\)/               { printf "  %s%s%s\n", ok,   $0, r; next }
            /(pam_unix|session) (opened|closed)/ { printf "  %s%s%s\n", d, $0, r; next }
            /CRON/                        { printf "  %s%s%s\n", warn, $0, r; next }
            { printf "  %s%s%s\n", d, $0, r }'
    }

    _hdr "🪵  Cron logs (since '$since', last $n lines)"
    if command -v journalctl >/dev/null 2>&1 && journalctl --version >/dev/null 2>&1; then
        local out
        out=$(journalctl -u cron -u crond --since "$since" --no-pager 2>/dev/null | tail -n "$n")
        if [ -z "$out" ]; then
            out=$(journalctl _COMM=cron _COMM=CRON --since "$since" --no-pager 2>/dev/null | tail -n "$n")
        fi
        if [ -n "$out" ]; then
            printf '%s\n' "$out" | _colorize
        else
            printf "  ${C_DIM}no journal entries for cron in this window${C_RST}\n"
        fi
    elif [ -r /var/log/cron.log ]; then
        tail -n "$n" /var/log/cron.log | _colorize
    elif [ -r /var/log/syslog ]; then
        grep -i cron /var/log/syslog 2>/dev/null | tail -n "$n" | _colorize
    else
        printf "  ${C_BAD}no log source available${C_RST}\n"
    fi

    _hdr "📊  Quick stats (last 24 h)"
    local stats
    if command -v journalctl >/dev/null 2>&1; then
        stats=$(journalctl -u cron --since "1 day ago" --no-pager 2>/dev/null)
    elif [ -r /var/log/syslog ]; then
        stats=$(grep -i cron /var/log/syslog 2>/dev/null)
    fi
    if [ -n "$stats" ]; then
        local total cmd err
        total=$(printf '%s\n' "$stats" | wc -l)
        cmd=$(printf '%s\n'   "$stats" | grep -c '(CMD)')
        err=$(printf '%s\n'   "$stats" | grep -ciE 'fail|error')
        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "Total lines" "$total"
        printf "  ${C_KEY}%-14s${C_RST} ${C_OK}%s${C_RST}\n"  "Job runs"    "$cmd"
        printf "  ${C_KEY}%-14s${C_RST} ${C_BAD}%s${C_RST}\n" "Errors"      "$err"
    else
        printf "  ${C_DIM}no data${C_RST}\n"
    fi

    printf "\n${C_DIM}>>  press any key to return to the menu  ${C_RST}"
    printf "${C_DIM}(env: BASH3LPER_CRON_SINCE / BASH3LPER_CRON_N)${C_RST}\n"
}
