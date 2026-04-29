#!/usr/bin/env bash
# title:    netwatch
# desc:     Real-time per-host throughput (from netdiag)
# requires: netwatch
# install:  apt install netdiag
# tags:     network,bandwidth,host
# doc: |
#   Lists active connections with their current rate. Older but light.
# examples:
#   netwatch -e eth0
#   netwatch -nt                  # no DNS, totals view

run() { run_traced "$(printf 'netwatch -e %q' "$(detect_iface)")"; }
