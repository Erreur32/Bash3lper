#!/usr/bin/env bash
# title:    Uptime
# desc:     Boot time, load averages, logged-in users
# requires: uptime
# install:  (built-in)
# tags:     system,info,load
# doc: |
#   `uptime` shows current time, system uptime, number of users and the
#   1/5/15 min load averages. Run `uptime -p` for a humanized form.
# examples:
#   uptime
#   uptime -p             # "up 4 days, 7 hours"
#   uptime -s             # boot timestamp
#   cat /proc/loadavg     # raw load averages

run() {
    uptime
    echo
    echo "Boot:    $(uptime -s)"
    echo "Pretty:  $(uptime -p)"
}
