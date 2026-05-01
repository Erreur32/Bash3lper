#!/usr/bin/env bash
# title:    Failed units
# desc:     systemd units currently in failed state
# requires: systemctl
# install:  (systemd)
# tags:     systemd,services,health
# best:     yes
# doc: |
#   First thing to check after a reboot or strange behaviour.
# examples:
#   systemctl --failed
#   systemctl status NAME
#   systemctl list-units --type=service --state=running
#   journalctl -u NAME --since today

run() { systemctl --failed; }
