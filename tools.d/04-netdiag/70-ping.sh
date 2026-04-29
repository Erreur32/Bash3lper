#!/usr/bin/env bash
# title:    ping
# desc:     Send 4 ICMP echo requests
# requires: ping
# install:  apt install iputils-ping
# cmd:      ping -c 4 <host>
# tags:     network,latency,diag
# doc: |
#   Most basic reachability test. Use -c to limit, -W to set timeout per probe.
# examples:
#   ping -c 4 example.com
#   ping -i 0.2 -c 50 host        # 200 ms interval
#   ping -s 1500 -M do host       # MTU probe (don't fragment)
#   ping -f host                  # flood (root, careful)

run() {
    local target
    read -r -p "  Host: " target
    [ -z "$target" ] && return
    run_traced "$(printf 'ping -c 4 %q' "$target")"
}
