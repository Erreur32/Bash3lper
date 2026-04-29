#!/usr/bin/env bash
# title:    journalctl -xe
# desc:     Recent system logs with explanations
# requires: journalctl
# install:  (systemd)
# tags:     logs,systemd,journal
# doc: |
#   `journalctl -xe` jumps to the end of the journal and prepends "EXPLANATIONS"
#   for known errors. Use less-style navigation (q to quit).
# examples:
#   journalctl -xe
#   journalctl -u sshd            # one unit
#   journalctl --since "1 hour ago"
#   journalctl --since today --until "2 hours ago"
#   journalctl -k                 # kernel only
#   journalctl _PID=1234

run() { journalctl -xe; }
