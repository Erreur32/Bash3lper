#!/usr/bin/env bash
# system.sh - host/runtime helpers.

# Project root: the directory containing this file's parent (lib/..).
BASH3LPER_LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASH3LPER_ROOT="$(cd "${BASH3LPER_LIB_DIR}/.." && pwd)"

# shellcheck source=lib/version.sh
source "${BASH3LPER_LIB_DIR}/version.sh"

export BASH3LPER_ROOT BASH3LPER_LIB_DIR

is_root() { [ "${EUID:-$(id -u)}" -eq 0 ]; }

require_root() {
    if ! is_root; then
        echo -e "\n   ${RED}This action requires root.${NOC}\n" >&2
        return 1
    fi
}

# Detect the active outbound interface, with override support.
detect_iface() {
    if [ -n "${BASH3LPER_IFACE-}" ]; then
        echo "${BASH3LPER_IFACE}"
        return 0
    fi
    local iface
    iface=$(ip route get 1.1.1.1 2>/dev/null | awk '{for (i=1;i<=NF;i++) if ($i=="dev") {print $(i+1); exit}}')
    [ -z "$iface" ] && iface=$(ip -br link show 2>/dev/null | awk '$1 != "lo" {print $1; exit}')
    echo "${iface:-eth0}"
}

# Cheap presence check.
has_cmd() { command -v "$1" >/dev/null 2>&1; }

# Append an action to the user's history log.
log_action() {
    local logdir="${BASH3LPER_HISTORY_DIR:-$HOME/.bash3lper}"
    mkdir -p "$logdir" 2>/dev/null || return 0
    printf '%s\t%s\n' "$(date +%FT%T)" "$*" >> "$logdir/history.log"
}

export -f is_root require_root detect_iface has_cmd log_action
