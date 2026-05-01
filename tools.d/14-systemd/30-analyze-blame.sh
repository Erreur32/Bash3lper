#!/usr/bin/env bash
# title:    Boot blame
# desc:     systemd-analyze - what slowed the last boot down
# requires: systemd-analyze
# install:  (systemd)
# tags:     systemd,boot,performance,analyze
# doc: |
#   Three views:
#     • analyze        - total firmware/loader/kernel/userspace times
#     • blame          - per-unit activation time, slowest first
#     • critical-chain - sequential dependency chain that gated the boot
# examples:
#   systemd-analyze
#   systemd-analyze blame                       # all units
#   systemd-analyze critical-chain
#   systemd-analyze plot > boot.svg             # visual timeline (run as root)

run() {
    echo "── Total boot time ──"
    systemd-analyze
    echo
    echo "── Top 20 by activation time ──"
    systemd-analyze blame --no-pager | head -20 | sed 's/^/  /'
    echo
    echo "── Critical chain ──"
    systemd-analyze critical-chain --no-pager
}
