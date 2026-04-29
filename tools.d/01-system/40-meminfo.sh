#!/usr/bin/env bash
# title:    Memory info
# desc:     Free/used/cached RAM, swap, top memory consumers
# requires: free
# install:  apt install procps
# tags:     system,memory,ram,swap,info
# doc: |
#   Shows free/used/buff/cached RAM and swap, plus the 5 heaviest processes
#   sorted by RSS via `ps`.
# examples:
#   free -h               # human-readable
#   free -m -s 2          # refresh every 2 s in MiB
#   vmstat 1 5            # 5 samples of vm stats, 1 s apart
#   ps aux --sort=-%mem | head

run() {
    echo "── free ──"
    free -h
    echo
    echo "── vmstat ──"
    vmstat
    echo
    echo "── top 5 by mem ──"
    ps -eo pid,user,%mem,rss,comm --sort=-%mem | head -6
}
