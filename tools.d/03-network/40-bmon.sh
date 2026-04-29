#!/usr/bin/env bash
# title:    bmon
# desc:     Per-interface bandwidth monitor with detailed stats
# requires: bmon
# install:  apt install bmon
# tags:     network,bandwidth,interface,interactive
# doc: |
#   ncurses tool with 3 panes: interface list, traffic graph, detailed stats.
#
#   Keys: ↑↓ select interface · g graph · d details · q quit
# examples:
#   bmon
#   bmon -p eth0,wlan0            # specific interfaces
#   bmon -r 0.5                   # half-second refresh

run() { bmon; }
