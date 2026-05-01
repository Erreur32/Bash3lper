#!/usr/bin/env bash
# title:    lnav
# desc:     Log navigator with syntax-aware queries (SQL on logs)
# requires: lnav
# install:  apt install lnav
# tags:     logs,interactive,sql,timeline
# best:     yes
# doc: |
#   Auto-detects log formats and lets you query them with SQL. Handles
#   gzipped files, follows live, merges multiple files by timestamp.
#
#   Keys: e/E error nav · w/W warning nav · /regex search · :command
# examples:
#   lnav                          # default: /var/log
#   lnav /var/log/syslog /var/log/auth.log
#   lnav -t                       # timestamp-merge stdin
#   lnav -c ';SELECT * FROM syslog_log WHERE log_level="error"'

run() { lnav; }
