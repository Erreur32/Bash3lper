#!/usr/bin/env bash
# title:    bandwhich
# desc:     Live per-process / per-connection / per-remote bandwidth (TUI)
# requires: bandwhich
# install:  cargo install bandwhich  ||  https://github.com/imsnif/bandwhich/releases
# cmd:      sudo bandwhich
# tags:     network,bandwidth,bandwhich,process,tui
# doc: |
#   Splits the wire into three live tables:
#     1. Process            — totals per binary
#     2. Connection         — per-flow source/dest/port
#     3. Remote address     — totals per remote IP (rDNS resolved)
#
#   Needs root or CAP_NET_RAW + CAP_NET_ADMIN to sniff the interface.
#   Filter the interface with `-i IFACE`; otherwise it picks the first
#   active one.
#
#   Useful flags:
#     -i IFACE        bind to a specific interface
#     -r              raw IPs (no rDNS lookups)
#     -t              total mode (one summary at exit)
#     --no-resolve    same as -r (newer versions)
# examples:
#   sudo bandwhich
#   sudo bandwhich -i eth0
#   sudo bandwhich -r              # skip DNS resolution

run() {
    # `-r` skips reverse-DNS so the address columns stay short (raw IPs only),
    # which saves a lot of horizontal space on remotes with long FQDNs.
    local args=(-r)
    if [ "$(id -u)" -ne 0 ]; then
        sudo bandwhich "${args[@]}"
    else
        bandwhich "${args[@]}"
    fi
}
