#!/usr/bin/env bash
# title:    fail2ban status
# desc:     Active jails and banned IPs — grouped & colored
# requires: fail2ban-client
# install:  apt install fail2ban
# tags:     security,bans,ssh,intrusion
# doc: |
#   Pretty grouped report:
#     • Service       — running state, jails configured
#     • Per jail      — failed (current/total), banned (current/total)
#     • Banned IPs    — listed inline; "(none)" when empty
#   Counts are colored: green = 0, yellow = some, red = many.
#   Honors NO_COLOR=1.
# examples:
#   fail2ban-client status                       # raw global summary
#   fail2ban-client status sshd                  # raw one jail
#   fail2ban-client set sshd unbanip 1.2.3.4
#   fail2ban-client set sshd banip 1.2.3.4
#   fail2ban-client reload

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
    _row() { printf "  ${C_KEY}%-18s${C_RST} ${C_VAL}%s${C_RST}\n" "$1" "$2"; }
    _hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    # Color a counter: 0 green, 1-4 yellow, 5+ red.
    _count_color() {
        local n=${1:-0}
        if   [ "$n" -ge 5 ]; then printf '%s' "$C_BAD"
        elif [ "$n" -gt 0 ]; then printf '%s' "$C_WARN"
        else                      printf '%s' "$C_OK"
        fi
    }

    # Service state via systemd if available, fallback to socket presence.
    local svc_state="unknown"
    if command -v systemctl >/dev/null 2>&1; then
        svc_state=$(systemctl is-active fail2ban 2>/dev/null || echo "unknown")
    fi

    _hdr "🛡  fail2ban — service"
    case "$svc_state" in
        active)   printf "  ${C_KEY}%-18s${C_RST} ${C_OK}%s${C_RST}\n"   "State" "active" ;;
        inactive) printf "  ${C_KEY}%-18s${C_RST} ${C_BAD}%s${C_RST}\n"  "State" "inactive" ;;
        failed)   printf "  ${C_KEY}%-18s${C_RST} ${C_BAD}%s${C_RST}\n"  "State" "failed" ;;
        *)        _row "State" "${svc_state}" ;;
    esac

    # Global status: number of jails + jail list.
    local global; global=$(fail2ban-client status 2>&1)
    if [ $? -ne 0 ] || ! grep -q "Jail list" <<<"$global"; then
        printf "  ${C_BAD}%s${C_RST}\n" "fail2ban-client unreachable:"
        printf "${C_DIM}%s${C_RST}\n" "$global" | sed 's/^/    /'
        printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
        return
    fi

    local njails jails
    njails=$(awk -F: '/Number of jail/{gsub(/^[ \t]+|[ \t]+$/,"",$2); print $2}' <<<"$global")
    jails=$( awk -F: '/Jail list/{gsub(/^[ \t]+|[ \t]+$/,"",$2); gsub(",","",$2); print $2}' <<<"$global")
    _row "Jails configured" "${njails:-0}"
    if [ -n "$jails" ]; then
        _row "Jails"            "$jails"
    else
        printf "  ${C_KEY}%-18s${C_RST} ${C_DIM}none${C_RST}\n" "Jails"
        printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
        return
    fi

    # Per-jail breakdown.
    local j out cur_fail tot_fail cur_ban tot_ban ips files
    for j in $jails; do
        out=$(fail2ban-client status "$j" 2>/dev/null)
        cur_fail=$(awk -F: '/Currently failed/{gsub(/[^0-9]/,"",$NF); print $NF; exit}' <<<"$out")
        tot_fail=$(awk -F: '/Total failed/    {gsub(/[^0-9]/,"",$NF); print $NF; exit}' <<<"$out")
        cur_ban=$( awk -F: '/Currently banned/{gsub(/[^0-9]/,"",$NF); print $NF; exit}' <<<"$out")
        tot_ban=$( awk -F: '/Total banned/    {gsub(/[^0-9]/,"",$NF); print $NF; exit}' <<<"$out")
        ips=$(     awk -F: '/Banned IP list/  {sub(/^[^:]*:[ \t]*/,"",$0); print; exit}' <<<"$out")
        files=$(   awk -F: '/File list/       {sub(/^[^:]*:[ \t]*/,"",$0); print; exit}' <<<"$out")
        cur_fail=${cur_fail:-0}; tot_fail=${tot_fail:-0}
        cur_ban=${cur_ban:-0};   tot_ban=${tot_ban:-0}

        _hdr "🚧  jail: $j"
        local cf cb
        cf=$(_count_color "$cur_fail")
        cb=$(_count_color "$cur_ban")
        printf "  ${C_KEY}%-18s${C_RST} %s%s${C_RST}  ${C_DIM}(total %s)${C_RST}\n" \
            "Currently failed" "$cf" "$cur_fail" "$tot_fail"
        printf "  ${C_KEY}%-18s${C_RST} %s%s${C_RST}  ${C_DIM}(total %s)${C_RST}\n" \
            "Currently banned" "$cb" "$cur_ban" "$tot_ban"
        if [ -n "$files" ]; then
            _row "File list" "$files"
        fi
        if [ -n "$ips" ] && [ "$ips" != " " ]; then
            local ip i=0
            printf "  ${C_KEY}%-18s${C_RST}\n" "Banned IPs"
            for ip in $ips; do
                printf "    ${C_BAD}•${C_RST} %s%s%s\n" "$C_VAL" "$ip" "$C_RST"
                i=$((i+1))
            done
            [ "$i" -eq 0 ] && printf "    ${C_DIM}(none)${C_RST}\n"
        else
            printf "  ${C_KEY}%-18s${C_RST} ${C_DIM}(none)${C_RST}\n" "Banned IPs"
        fi
    done

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
