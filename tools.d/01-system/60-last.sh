#!/usr/bin/env bash
# title:    Last logins
# desc:     Recent login history from /var/log/wtmp
# requires: last
# install:  apt install util-linux
# tags:     system,users,security,audit
# doc: |
#   Reads /var/log/wtmp and prints recent successful logins. Use -F to print
#   full timestamps and -n N to limit count.
# examples:
#   last -F | head -30
#   last reboot           # only system reboots
#   last -x               # include shutdown/runlevel events
#   lastb -F              # FAILED login attempts (need root)

run() { last -F | head -30; }
