#!/usr/bin/env bash
# title:    Memory info
# desc:     Free/used/cached RAM, swap, top memory consumers
# requires: free
# install:  apt install procps
# tags:     system,memory,ram,swap,info
# doc: |
#   Grouped report:
#     • RAM     — total/used/free/buff/cached + usage bar
#     • Swap    — total/used/free + usage bar
#     • Top 5   — heaviest processes by RSS
# examples:
#   free -h
#   free -m -s 2
#   vmstat 1 5
#   ps aux --sort=-%mem | head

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

    _humanize() {  # KiB -> H
        awk -v k="$1" 'BEGIN{
            split("KiB MiB GiB TiB",u); v=k
            for(i=1;i<4 && v>=1024;i++) v/=1024
            printf "%.1f %s", v, u[i]
        }'
    }

    _bar() {  # used total width
        local used=$1 total=$2 width=${3:-30}
        [ "$total" -le 0 ] && total=1
        local pct=$(( used * 100 / total ))
        local fill=$(( used * width / total ))
        [ "$fill" -gt "$width" ] && fill=$width
        local color=$C_OK
        [ "$pct" -ge 60 ] && color=$C_WARN
        [ "$pct" -ge 85 ] && color=$C_BAD
        local bar empty
        bar=$(printf '%*s' "$fill" '' | tr ' ' '█')
        empty=$(printf '%*s' "$((width-fill))" '' | tr ' ' '░')
        printf "${color}%s${C_DIM}%s${C_RST} ${color}%3d%%${C_RST}" "$bar" "$empty" "$pct"
    }

    # Read /proc/meminfo (KiB)
    local total avail used freem buffers cached swapt swapf swapu
    total=$(awk '/^MemTotal:/   {print $2}' /proc/meminfo)
    avail=$(awk '/^MemAvailable:/{print $2}' /proc/meminfo)
    freem=$(awk '/^MemFree:/    {print $2}' /proc/meminfo)
    buffers=$(awk '/^Buffers:/  {print $2}' /proc/meminfo)
    cached=$(awk '/^Cached:/    {print $2}' /proc/meminfo)
    swapt=$(awk '/^SwapTotal:/  {print $2}' /proc/meminfo)
    swapf=$(awk '/^SwapFree:/   {print $2}' /proc/meminfo)
    used=$(( total - avail ))
    swapu=$(( swapt - swapf ))

    _hdr "💾  RAM"
    _row "Total"     "$(_humanize "$total")"
    _row "Used"      "$(_humanize "$used") ${C_DIM}(avail $(_humanize "$avail"))${C_RST}"
    _row "Free"      "$(_humanize "$freem")"
    _row "Buffers"   "$(_humanize "$buffers")"
    _row "Cached"    "$(_humanize "$cached")"
    printf "  ${C_KEY}%-14s${C_RST} %s\n" "Usage" "$(_bar "$used" "$total")"

    _hdr "🔁  Swap"
    if [ "${swapt:-0}" -gt 0 ]; then
        _row "Total"  "$(_humanize "$swapt")"
        _row "Used"   "$(_humanize "$swapu")"
        _row "Free"   "$(_humanize "$swapf")"
        printf "  ${C_KEY}%-14s${C_RST} %s\n" "Usage" "$(_bar "$swapu" "$swapt")"
    else
        printf "  ${C_DIM}no swap configured${C_RST}\n"
    fi

    _hdr "🔥  Top 5 by RSS"
    printf "  ${C_DIM}%-7s %-10s %5s %10s  %s${C_RST}\n" "PID" "USER" "%MEM" "RSS" "COMMAND"
    ps -eo pid,user,%mem,rss,comm --sort=-rss --no-headers | head -5 \
      | awk -v v="$C_VAL" -v r="$C_RST" '
          {
              rss_kb=$4; split("KiB MiB GiB",u); j=1
              while (rss_kb>=1024 && j<3) { rss_kb/=1024; j++ }
              printf "  %s%-7s %-10s %5s %7.1f %s  %s%s\n", v, $1,$2,$3, rss_kb, u[j], $5, r
          }'

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
