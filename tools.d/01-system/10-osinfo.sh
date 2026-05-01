#!/usr/bin/env bash
# title:    OS info
# desc:     Kernel, distro release, hardware platform, CPU, virt
# requires: uname
# install:  (built-in)
# tags:     system,info,kernel,cpu,distro
# doc: |
#   Pretty grouped report:
#     • Kernel        - uname -a / -r / -m
#     • Distribution  - /etc/os-release (or lsb_release fallback)
#     • Hardware      - CPU model, cores, arch, virtualization
#   Honors NO_COLOR=1.
# examples:
#   uname -a
#   uname -r              # kernel version only
#   lsb_release -a        # distro release info (Debian/Ubuntu)
#   cat /etc/os-release   # systemd-style release info
#   lscpu                 # full CPU details
#   systemd-detect-virt   # vm/container hypervisor

run() {
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'   # orange bold
        C_KEY=$'\e[38;5;39m'      # cyan
        C_VAL=$'\e[38;5;255m'     # bright white
        C_HR=$'\e[38;5;240m'      # grey rule
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""
    fi

    local W=64
    local LINE; LINE="$(printf '%*s' "$W" '' | tr ' ' '─')"

    _row()  { printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "$1" "$2"; }
    _hdr()  { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    _hdr "🐧  OS / Kernel"
    _row "Kernel"   "$(uname -s) $(uname -r)"
    _row "Build"    "$(uname -v)"
    _row "Arch"     "$(uname -m)"
    _row "Hostname" "$(uname -n)"

    _hdr "📦  Distribution"
    if [ -r /etc/os-release ]; then
        # shellcheck disable=SC1091
        . /etc/os-release
        _row "Name"     "${PRETTY_NAME:-${NAME:-unknown}}"
        _row "Version"  "${VERSION:-${VERSION_ID:-?}}"
        _row "ID"       "${ID:-?}${ID_LIKE:+ (${ID_LIKE})}"
        [ -n "${HOME_URL-}" ]    && _row "URL"     "$HOME_URL"
        [ -n "${SUPPORT_URL-}" ] && _row "Support" "$SUPPORT_URL"
    elif command -v lsb_release >/dev/null 2>&1; then
        lsb_release -a 2>/dev/null | sed "s/^/  /"
    else
        echo "  no distribution info available"
    fi

    _hdr "🖥  Hardware"
    if command -v lscpu >/dev/null 2>&1; then
        local model cores threads vendor
        model=$(lscpu | awk -F': +' '/Model name/{print $2; exit}')
        cores=$(lscpu | awk -F': +' '/^CPU\(s\):/{print $2; exit}')
        threads=$(lscpu | awk -F': +' '/Thread\(s\) per core/{print $2; exit}')
        vendor=$(lscpu | awk -F': +' '/Vendor ID/{print $2; exit}')
        _row "CPU"     "${model:-unknown}"
        _row "Vendor"  "${vendor:-?}"
        _row "Cores"   "${cores:-?} CPU(s) - ${threads:-?} thread(s)/core"
    else
        _row "CPU" "$(awk -F': ' '/model name/{print $2; exit}' /proc/cpuinfo)"
    fi
    if command -v systemd-detect-virt >/dev/null 2>&1; then
        _row "Virt" "$(systemd-detect-virt 2>/dev/null || echo none)"
    fi
    _row "Uptime" "$(uptime -p 2>/dev/null | sed 's/^up //')"

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
