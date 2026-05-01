#!/usr/bin/env bash
# title:    Hostname & DNS
# desc:     Local name, FQDN, IPs, DNS servers, default route
# requires: hostname
# install:  (built-in)
# tags:     system,info,network,dns
# doc: |
#   Grouped report:
#     • Identity   — short / FQDN / domain
#     • Addresses  — IPv4 + IPv6 per interface (ip -br)
#     • DNS        — nameservers (/etc/resolv.conf or resolvectl)
#     • Gateway    — default route + public IP (best-effort)
# examples:
#   hostname -s
#   hostname -f
#   hostname -I
#   resolvectl status
#   ip -br addr
#   ip route show default

run() {
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR C_OK
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'
        C_KEY=$'\e[38;5;39m'
        C_VAL=$'\e[38;5;255m'
        C_HR=$'\e[38;5;240m'
        C_OK=$'\e[38;5;46m'
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""; C_OK=""
    fi
    local LINE; LINE="$(printf '%64s' '' | tr ' ' '─')"
    _row() { printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "$1" "$2"; }
    _hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    _hdr "🏷  Identity"
    _row "Short"  "$(hostname -s)"
    _row "FQDN"   "$(hostname -f 2>/dev/null || echo n/a)"
    _row "Domain" "$(hostname -d 2>/dev/null || echo n/a)"

    _hdr "🌐  Addresses"
    if command -v ip >/dev/null 2>&1; then
        ip -br addr 2>/dev/null \
          | awk -v k="$C_KEY" -v v="$C_VAL" -v r="$C_RST" -v d="$C_DIM" '
              {
                  iface=$1; state=$2; $1=""; $2=""; sub(/^  */,"")
                  printf "  %s%-10s%s %s%-6s%s %s%s%s\n", k, iface, r, d, state, r, v, $0, r
              }'
    else
        _row "IPs" "$(hostname -I 2>/dev/null || hostname -i)"
    fi

    _hdr "📡  DNS"
    if command -v resolvectl >/dev/null 2>&1 && resolvectl status >/dev/null 2>&1; then
        resolvectl dns 2>/dev/null | sed "s/^/  /"
        echo
        local search
        search=$(resolvectl domain 2>/dev/null | awk 'NR>1{$1=""; print}' | xargs)
        [ -n "$search" ] && _row "Search" "$search"
    elif [ -r /etc/resolv.conf ]; then
        local n=0
        while read -r ns; do
            n=$((n+1))
            _row "ns${n}" "$ns"
        done < <(awk '/^nameserver/ {print $2}' /etc/resolv.conf)
        local search
        search=$(awk '/^search/ {$1=""; print; exit}' /etc/resolv.conf | xargs)
        [ -n "$search" ] && _row "Search" "$search"
    else
        echo "  no DNS configuration found"
    fi

    _hdr "🚪  Gateway"
    if command -v ip >/dev/null 2>&1; then
        local gw dev
        gw=$(ip route show default 2>/dev/null | awk 'NR==1{print $3}')
        dev=$(ip route show default 2>/dev/null | awk 'NR==1{print $5}')
        _row "Default" "${gw:-n/a}${dev:+   ${C_DIM}via ${dev}${C_RST}}"
    fi
    if command -v curl >/dev/null 2>&1; then
        local pub
        pub=$(curl -fsS --max-time 2 https://ifconfig.me 2>/dev/null \
              || curl -fsS --max-time 2 https://api.ipify.org 2>/dev/null)
        [ -n "$pub" ] && _row "Public IP" "$pub"
    fi

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
