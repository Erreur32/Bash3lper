#!/usr/bin/env bash
# title:    nethogs
# desc:     Bandwidth grouped by *process* (not host)
# requires: nethogs
# install:  apt install nethogs
# tags:     network,bandwidth,process,interactive
# doc: |
#   Unique in showing which PID/program is generating the traffic. Useful to
#   answer "who is hammering my uplink?".
#
#   Keys: m cycle units · s sort by sent · r sort by recv · q quit
# examples:
#   nethogs                       # default iface
#   nethogs eth0
#   nethogs -p eth0               # promiscuous
#   nethogs -d 5                  # refresh every 5 s

run() { run_traced "$(printf 'nethogs -p %q' "$(detect_iface)")"; }
