#!/usr/bin/env bash
# title:    traceroute
# desc:     Trace network path to a host
# requires: traceroute
# install:  apt install traceroute
# cmd:      traceroute <host>
# tags:     network,routing,diag
# doc: |
#   Sends UDP/ICMP/TCP probes with increasing TTL to discover each router
#   along the path. Use -T (TCP SYN) when ICMP is filtered.
# examples:
#   traceroute example.com
#   traceroute -T -p 443 host     # TCP SYN to 443 (good through firewalls)
#   traceroute -I host            # ICMP (often blocked)
#   traceroute -n host            # no DNS

run() {
    local target
    read -r -p "  Host: " target
    [ -z "$target" ] && return
    run_traced "$(printf 'traceroute %q' "$target")"
}
