#!/usr/bin/env bash
# title:    mtr
# desc:     Continuous traceroute + ping per hop
# requires: mtr
# install:  apt install mtr-tiny
# cmd:      mtr <host>
# tags:     network,latency,routing,diag
# best:     yes
# doc: |
#   Best tool to diagnose intermittent path issues: shows loss% and latency
#   for each hop, refreshed live.
# examples:
#   mtr 8.8.8.8
#   mtr -r 1.1.1.1                # report mode (10 cycles, then quit)
#   mtr -T -P 443 host            # TCP probes on port 443
#   mtr -n host                   # no DNS

run() {
    local target
    read -r -p "  Host: " target
    [ -z "$target" ] && return
    run_traced "$(printf 'mtr %q' "$target")"
}
