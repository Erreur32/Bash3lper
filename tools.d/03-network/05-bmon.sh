#!/usr/bin/env bash
# title:    bmon
# desc:     Per-interface bandwidth monitor with detailed stats
# requires: bmon
# install:  apt install bmon
# tags:     network,bandwidth,interface,interactive
# best:     yes
# doc: |
#   ncurses tool with 3 panes: interface list, traffic graph, detailed stats.
#
#   Auto-selects the default-route interface (skips `lo`). Override:
#     BASH3LPER_BMON_IFACE=eth0   # force interface
#   Keys: ↑↓ select interface · g graph · d details · q quit
# examples:
#   bmon
#   bmon -p eth0,wlan0            # specific interfaces
#   bmon -r 0.5                   # half-second refresh

run() {
    local iface="${BASH3LPER_BMON_IFACE-}"
    if [ -z "$iface" ] && command -v ip >/dev/null 2>&1; then
        iface=$(ip -4 route show default 2>/dev/null | awk '{print $5; exit}')
        # Fallback: first UP non-loopback interface.
        if [ -z "$iface" ]; then
            iface=$(ip -o link show up 2>/dev/null \
                    | awk -F': ' '$2!="lo"{print $2; exit}')
        fi
    fi
    if [ -n "$iface" ]; then
        bmon -p "$iface"
    else
        bmon
    fi
}
