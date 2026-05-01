#!/usr/bin/env bash
# title:    gping
# desc:     Ping with a real-time chart (multi-host comparison)
# requires: gping
# install:  https://github.com/orf/gping/releases
# cmd:      gping HOST [HOST2 …]
# tags:     network,ping,gping,visual,graph
# doc: |
#   Live ASCII graph of round-trip times. Pass several hosts to compare
#   them on the same chart (a great gateway-vs-internet sanity check).
#
#   Common flags:
#     -n FREQ           pings per second (default 1)
#     -b N              buffer N seconds in the graph
#     -i IP[,IP…]       comma-separated list (alt syntax)
#     --cmd "CMD ARGS"  graph anything that prints a number per line
#     -4 / -6           force IPv4 / IPv6
# examples:
#   gping 1.1.1.1 8.8.8.8
#   gping 1.1.1.1 -n 5 -b 60
#   gping --cmd 'curl -s -o /dev/null -w %{time_total} https://example.com'

run() {
    local hosts
    read -r -p "  Hosts (space-separated) [1.1.1.1 8.8.8.8]: " hosts
    hosts="${hosts:-1.1.1.1 8.8.8.8}"
    run_traced "gping $hosts"
}
