#!/usr/bin/env bash
# title:    journalctl errors
# desc:     Errors and worse since boot
# requires: journalctl
# install:  (systemd)
# tags:     logs,systemd,journal,errors
# doc: |
#   Severity levels: 0 emerg, 1 alert, 2 crit, 3 err, 4 warning, 5 notice,
#   6 info, 7 debug.
# examples:
#   journalctl -p err -b          # err and worse since current boot
#   journalctl -p warning -b
#   journalctl --list-boots       # boot ids
#   journalctl -b -1 -p err       # previous boot

run() { journalctl -p err -b; }
