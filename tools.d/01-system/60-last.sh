#!/usr/bin/env bash
# title:    Last logins
# desc:     Recent login history from /var/log/wtmp + reboots + bad attempts
# requires: last
# install:  apt install util-linux
# tags:     system,users,security,audit
# doc: |
#   Grouped report:
#     • Logins   — last 20 successful sessions (from /var/log/wtmp)
#     • Reboots  — last 5 boots
#     • Failed   — last 10 failed attempts (lastb, needs root)
#   Override count with BASH3LPER_LAST_N (default 20).
# examples:
#   last -F | head -30
#   last reboot
#   last -x
#   lastb -F                # needs root

run() {
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR C_BAD
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'
        C_KEY=$'\e[38;5;39m'
        C_VAL=$'\e[38;5;255m'
        C_HR=$'\e[38;5;240m'
        C_BAD=$'\e[38;5;196m'
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""; C_BAD=""
    fi
    local LINE; LINE="$(printf '%64s' '' | tr ' ' '─')"
    _hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    local n="${BASH3LPER_LAST_N:-20}"

    _hdr "📜  Last logins (top $n)"
    if command -v last >/dev/null 2>&1; then
        last -F -n "$n" 2>/dev/null \
          | grep -v '^wtmp begins' \
          | awk 'NF' \
          | awk -v v="$C_VAL" -v d="$C_DIM" -v r="$C_RST" '
              { printf "  %s%s%s\n", v, $0, r }'
    else
        echo "  ${C_BAD}last(1) not installed${C_RST}"
    fi

    _hdr "🔁  Reboots (top 5)"
    last -F -x reboot 2>/dev/null | head -5 \
      | awk -v v="$C_VAL" -v r="$C_RST" '{ printf "  %s%s%s\n", v, $0, r }'

    _hdr "⛔  Failed logins (top 10)"
    if [ "$EUID" -eq 0 ] && command -v lastb >/dev/null 2>&1; then
        if [ -s /var/log/btmp ]; then
            lastb -F 2>/dev/null | head -10 \
              | awk 'NF' \
              | awk -v b="$C_BAD" -v r="$C_RST" '{ printf "  %s%s%s\n", b, $0, r }'
        else
            printf "  ${C_DIM}no failed-login records (/var/log/btmp empty)${C_RST}\n"
        fi
    else
        printf "  ${C_DIM}lastb requires root — skipped${C_RST}\n"
    fi

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
