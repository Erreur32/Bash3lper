#!/usr/bin/env bash
# title:    Failed logins
# desc:     lastb -F (failed login attempts, root only)
# requires: lastb
# install:  apt install util-linux
# tags:     security,users,audit,intrusion
# doc: |
#   Reads /var/log/btmp; needs root. Pair with fail2ban for active defense.
# examples:
#   lastb -F | head -30
#   lastb -p now                  # currently failing
#   lastb -i                      # show source IPs
#   awk '{print $3}' <(lastb) | sort | uniq -c | sort -rn | head

run() { lastb -F | head -30; }
