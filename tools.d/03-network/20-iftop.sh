#!/usr/bin/env bash
# title:    iftop
# desc:     Bandwidth usage per host pair, like top for traffic
# requires: iftop
# install:  apt install iftop
# tags:     network,bandwidth,host,interactive
# best:     yes
# doc: |
#   Sorted live list of hostpair-bandwidth (src↔dst). Press h for help.
#
#   Keys (in TUI):
#     n  toggle DNS resolution      p  toggle port display
#     s  toggle source              d  toggle destination
#     1/2/3  sort by 2/10/40 s avg
# examples:
#   iftop -i eth0
#   iftop -P                      # show ports
#   iftop -nNB                    # no DNS, no ports, bytes-per-sec
#   iftop -i eth0 -f 'port 443'   # BPF filter

run() { run_traced "$(printf 'iftop -i %q' "$(detect_iface)")"; }
