#!/usr/bin/env bash
# title:    All crontabs & timers
# desc:     User crontabs, /etc/cron.{d,hourly,daily,...}, anacron, systemd timers
# requires: crontab
# install:  apt install cron
# tags:     cron,scheduling,timers,audit,systemd
# doc: |
#   Grouped report — every scheduled job source on the box:
#     • User crontabs    — every login user (UID ≥ 1000) with a non-empty
#                          crontab; root crontab too if present
#     • System crontab   — /etc/crontab
#     • Drop-ins         — /etc/cron.d/*
#     • Periodic dirs    — /etc/cron.{hourly,daily,weekly,monthly}/
#     • Anacron          — /etc/anacrontab (if installed)
#     • systemd timers   — `systemctl list-timers --all`
#     • Service status   — cron.service / atd.service active state
#
#   Comments and env lines are dimmed so real schedules pop. Honors NO_COLOR=1.
# examples:
#   crontab -l
#   crontab -u USER -l
#   ls /etc/cron.d/
#   systemctl list-timers --all
#   cat /etc/anacrontab
#   journalctl -u cron --since today

run() {
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR C_OK C_BAD C_WARN C_SCHED C_CMT
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'
        C_KEY=$'\e[38;5;39m'
        C_VAL=$'\e[38;5;255m'
        C_HR=$'\e[38;5;240m'
        C_OK=$'\e[38;5;46m'
        C_BAD=$'\e[38;5;196m'
        C_WARN=$'\e[38;5;226m'
        C_SCHED=$'\e[38;5;177m'
        C_CMT=$'\e[38;5;244m'
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""
        C_OK=""; C_BAD=""; C_WARN=""; C_SCHED=""; C_CMT=""
    fi
    local LINE; LINE="$(printf '%72s' '' | tr ' ' '─')"
    _hdr()    { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }
    _subhdr() { printf "\n  ${C_KEY}▸ %s${C_RST}\n" "$1"; }

    _fmt_cron() {
        awk -v s="$C_SCHED" -v c="$C_CMT" -v v="$C_VAL" -v r="$C_RST" -v d="$C_DIM" '
            /^[[:space:]]*$/ { next }
            /^[[:space:]]*#/ { printf "    %s%s%s\n", c, $0, r; next }
            /^[A-Z_][A-Z0-9_]*=/ { printf "    %s%s%s\n", d, $0, r; next }
            /^[[:space:]]*@(reboot|yearly|annually|monthly|weekly|daily|midnight|hourly)\b/ {
                kw=$1; rest=""
                for (i=2;i<=NF;i++) rest = rest (i==2?"":" ") $i
                printf "    %s%-12s%s %s%s%s\n", s, kw, r, v, rest, r
                next
            }
            {
                sched = $1 " " $2 " " $3 " " $4 " " $5
                rest=""
                for (i=6;i<=NF;i++) rest = rest (i==6?"":" ") $i
                printf "    %s%-20s%s %s%s%s\n", s, sched, r, v, rest, r
            }'
    }

    _hdr "👤  User crontabs"
    local found=0 user uid shell out
    if out=$(crontab -u root -l 2>/dev/null) && [ -n "$out" ]; then
        _subhdr "root"
        printf '%s\n' "$out" | _fmt_cron
        found=$((found+1))
    fi
    while IFS=: read -r user _ uid _ _ _ shell; do
        [ "$user" = "root" ] && continue
        if [ "$uid" -ge 1000 ] \
            && [ "$shell" != "/usr/sbin/nologin" ] \
            && [ "$shell" != "/bin/false" ]; then
            if out=$(crontab -u "$user" -l 2>/dev/null) && [ -n "$out" ]; then
                _subhdr "$user  ${C_DIM}(uid $uid)${C_RST}"
                printf '%s\n' "$out" | _fmt_cron
                found=$((found+1))
            fi
        fi
    done < /etc/passwd
    [ "$found" -eq 0 ] && printf "  ${C_DIM}no user crontab installed${C_RST}\n"

    _hdr "📋  /etc/crontab"
    if [ -r /etc/crontab ]; then
        _fmt_cron < /etc/crontab
    else
        printf "  ${C_DIM}missing${C_RST}\n"
    fi

    _hdr "📂  /etc/cron.d"
    if compgen -G "/etc/cron.d/*" >/dev/null; then
        local f
        for f in /etc/cron.d/*; do
            [ -f "$f" ] || continue
            _subhdr "$(basename "$f")"
            _fmt_cron < "$f"
        done
    else
        printf "  ${C_DIM}empty${C_RST}\n"
    fi

    _hdr "📅  Periodic drop-in dirs"
    local d count
    for d in /etc/cron.hourly /etc/cron.daily /etc/cron.weekly /etc/cron.monthly; do
        if [ -d "$d" ]; then
            count=$(find "$d" -mindepth 1 -maxdepth 1 -type f 2>/dev/null | wc -l)
            printf "  ${C_KEY}%-22s${C_RST} ${C_VAL}%s file(s)${C_RST}\n" "$d" "$count"
            if [ "$count" -gt 0 ]; then
                find "$d" -mindepth 1 -maxdepth 1 -type f -printf '    • %f\n' 2>/dev/null \
                  | sed "s/^/${C_DIM}/; s/$/${C_RST}/"
            fi
        fi
    done

    _hdr "🕓  anacron"
    if [ -r /etc/anacrontab ]; then
        grep -vE '^[[:space:]]*(#|$)' /etc/anacrontab \
          | awk -v v="$C_VAL" -v s="$C_SCHED" -v r="$C_RST" '
              /^[A-Z_]+=/ { print "    " $0; next }
              { printf "    %s%-8s %-8s %-12s%s %s%s%s\n", s,$1,$2,$3,r,v,substr($0,index($0,$4)),r }'
    else
        printf "  ${C_DIM}not installed (no /etc/anacrontab)${C_RST}\n"
    fi

    _hdr "⏲  systemd timers"
    if command -v systemctl >/dev/null 2>&1; then
        systemctl list-timers --all --no-pager 2>/dev/null \
          | awk 'NR==1 || NF>0' \
          | head -25 \
          | sed "s/^/  /"
    else
        printf "  ${C_DIM}systemctl not available${C_RST}\n"
    fi

    _hdr "⚙  Service status"
    local svc state
    for svc in cron.service crond.service atd.service; do
        if systemctl list-unit-files "$svc" --no-pager 2>/dev/null | grep -q "^$svc"; then
            state=$(systemctl is-active "$svc" 2>/dev/null)
            case "$state" in
                active)   printf "  ${C_OK}●${C_RST} %-18s ${C_OK}%s${C_RST}\n" "$svc" "$state" ;;
                inactive|failed) printf "  ${C_BAD}●${C_RST} %-18s ${C_BAD}%s${C_RST}\n" "$svc" "$state" ;;
                *)        printf "  ${C_WARN}●${C_RST} %-18s ${C_WARN}%s${C_RST}\n" "$svc" "$state" ;;
            esac
        fi
    done

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
