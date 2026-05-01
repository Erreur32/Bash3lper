#!/usr/bin/env bash
# title:    vnstat
# desc:     Long-term traffic accounting (hourly/daily/monthly)
# requires: vnstat
# install:  apt install vnstat
# tags:     network,bandwidth,history,daemon
# doc: |
#   Logs traffic in a SQLite-ish DB updated by `vnstatd`. Unlike live tools,
#   vnstat shows historical totals - perfect for ISP quotas.
# examples:
#   vnstat -s                     # summary (today, yesterday, this month)
#   vnstat -h                     # last 24 h (hourly)
#   vnstat -d                     # daily
#   vnstat -m                     # monthly
#   vnstat -t                     # top days
#   vnstat -l                     # live mode (current rate)

run() {
    echo "── summary ──";  vnstat -s
    echo "── today ──";    vnstat -t
    echo "── monthly ──";  vnstat -m
}
