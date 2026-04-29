#!/usr/bin/env bash
# title:    speedometer
# desc:     Animated progress bars for tx/rx
# requires: speedometer
# install:  apt install speedometer
# tags:     network,bandwidth,interactive
# doc: |
#   Visual bar-style throughput; can also monitor file growth.
# examples:
#   speedometer -r eth0 -t eth0   # rx and tx on the same iface
#   speedometer -f /var/log/big   # watch file size

run() {
    local i; i=$(detect_iface)
    run_traced "$(printf 'speedometer -r %q -t %q' "$i" "$i")"
}
