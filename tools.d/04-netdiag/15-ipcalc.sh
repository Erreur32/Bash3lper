#!/usr/bin/env bash
# title:    ipcalc
# desc:     IP / CIDR subnet calculator - net, broadcast, range, hosts
# requires: ipcalc
# install:  apt install ipcalc
# cmd:      ipcalc CIDR
# tags:     netdiag,ip,cidr,subnet,ipcalc,calculator
# doc: |
#   Decomposes any IP address with prefix or netmask into:
#     • Network / Netmask / Broadcast
#     • HostMin .. HostMax (and total host count)
#     • Wildcard mask
#     • Class (A/B/C, RFC1918, etc.)
#
#   Useful flags:
#     -n        no colors / no ANSI
#     -b        no binary representation
#     -h        skip HTML output (just text)
#     SPLIT     split a network into smaller subnets
#     DEAGG     deaggregate a CIDR range
# examples:
#   ipcalc 192.168.1.0/24
#   ipcalc 10.0.0.0/8 255.255.0.0
#   ipcalc 192.168.1.0/24 - 192.168.1.128
#   ipcalc 192.168.0.0/16 -s 64                # split into 64-host subnets

run() {
    local target
    read -r -e -p "  IP/CIDR (e.g. 192.168.1.0/24): " target
    [ -z "$target" ] && return 0
    run_traced "$(printf 'ipcalc %q' "$target")"
}
