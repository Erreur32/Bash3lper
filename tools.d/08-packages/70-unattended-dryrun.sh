#!/usr/bin/env bash
# title:    unattended-upgrades dry-run
# desc:     Verify what unattended-upgrades would install (no changes)
# requires: unattended-upgrade
# install:  apt install unattended-upgrades
# cmd:      unattended-upgrade --dry-run -d
# tags:     packages,security,upgrades,unattended,verify
# doc: |
#   Pure read-only check: tells you which packages the unattended-upgrades
#   service would install on its next run, plus all blockers (held packages,
#   missing origins, blacklist matches). The `-d` flag adds debug output so
#   you can see every decision the picker made.
#
#   Config files (in case you need to tune what's allowed):
#     /etc/apt/apt.conf.d/50unattended-upgrades
#     /etc/apt/apt.conf.d/20auto-upgrades
# examples:
#   unattended-upgrade --dry-run -d
#   unattended-upgrade --dry-run -d 2>&1 | grep -E 'package|origin|kept'
#   sudo journalctl -u unattended-upgrades -n 100 --no-pager

run() {
    if [ "$(id -u)" -ne 0 ]; then
        echo "  unattended-upgrade needs root to read its lists. Re-run as sudo."
    fi
    unattended-upgrade --dry-run -d
}
