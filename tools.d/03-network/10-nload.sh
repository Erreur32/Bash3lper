#!/usr/bin/env bash
# title:    nload
# desc:     Real-time bandwidth graph per interface
# requires: nload
# install:  apt install nload
# tags:     network,bandwidth,interactive
# doc: |
#   Two stacked graphs (incoming/outgoing) with current/avg/min/max/total.
#   Switch interface with arrow keys.
# examples:
#   nload                         # all interfaces
#   nload eth0                    # specific iface
#   nload -m                      # multi-interface tiled view
#   nload -u M -U G               # units: M=MBit, G=GByte

run() { run_traced "$(printf 'nload %q' "$(detect_iface)")"; }
