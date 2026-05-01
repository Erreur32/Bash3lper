#!/usr/bin/env bash
# title:    Uptime
# desc:     Boot time, load averages, logged-in users
# requires: uptime
# install:  (built-in)
# tags:     system,info,load
# doc: |
#   Grouped report:
#     • Boot      - boot timestamp, pretty uptime
#     • Load      - 1/5/15 min averages, color-coded against #CPU
#     • Sessions  - quick session count from `who`
# examples:
#   uptime
#   uptime -p             # "up 4 days, 7 hours"
#   uptime -s             # boot timestamp
#   cat /proc/loadavg     # raw load averages

run() {
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR C_OK C_WARN C_BAD
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'
        C_KEY=$'\e[38;5;39m'
        C_VAL=$'\e[38;5;255m'
        C_HR=$'\e[38;5;240m'
        C_OK=$'\e[38;5;46m'
        C_WARN=$'\e[38;5;226m'
        C_BAD=$'\e[38;5;196m'
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""
        C_OK=""; C_WARN=""; C_BAD=""
    fi
    local LINE; LINE="$(printf '%64s' '' | tr ' ' '─')"
    _row() { printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "$1" "$2"; }
    _hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    _hdr "⏱  Boot"
    _row "Now"     "$(date '+%Y-%m-%d %H:%M:%S %Z')"
    _row "Boot at" "$(uptime -s 2>/dev/null || echo n/a)"
    _row "Uptime"  "$(uptime -p 2>/dev/null | sed 's/^up //')"

    _hdr "📈  Load average"
    local ncpu la1 la5 la15 procs
    ncpu=$(nproc 2>/dev/null || echo 1)
    read -r la1 la5 la15 procs _ < /proc/loadavg
    _color_for() {
        awk -v l="$1" -v n="$ncpu" -v g="$C_OK" -v y="$C_WARN" -v r="$C_BAD" -v z="$C_RST" \
            'BEGIN{ if (l < n*0.7) print g; else if (l < n*1.5) print y; else print r }'
    }
    printf "  ${C_KEY}%-14s${C_RST} %s%s${C_RST}  %s%s${C_RST}  %s%s${C_RST}  ${C_DIM}(over %s CPU)${C_RST}\n" \
        "1 / 5 / 15m" \
        "$(_color_for "$la1")"  "$la1" \
        "$(_color_for "$la5")"  "$la5" \
        "$(_color_for "$la15")" "$la15" \
        "$ncpu"
    _row "Run/total"   "$procs"

    _hdr "👥  Sessions"
    local nusers
    nusers=$(who 2>/dev/null | wc -l)
    _row "Logged-in" "$nusers user(s)"
    if [ "$nusers" -gt 0 ]; then
        who | awk -v c="${C_DIM}" -v r="${C_RST}" '{printf "    %s•%s %s\n", c, r, $0}'
    fi

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
