#!/usr/bin/env bash
# title:    Last logins
# desc:     last -F (recent successful logins)
# requires: last
# install:  apt install util-linux
# tags:     security,users,audit
# doc: |
#   Shows /var/log/wtmp. Use lastlog for one-line-per-user summary.
# examples:
#   last -F | head -30
#   last -p now                   # currently logged in
#   last -p 2024-01-01            # who was logged in at that time
#   lastlog                       # latest per user

run() { last -F | head -30; }
