#!/usr/bin/env bash
# title:    multitail
# desc:     Tail multiple files in split panes with coloring
# requires: multitail
# install:  apt install multitail
# tags:     logs,interactive,multi
# doc: |
#   Multiple log files at once with regex-based highlighting.
# examples:
#   multitail /var/log/syslog /var/log/auth.log
#   multitail -i /var/log/syslog -i /var/log/auth.log
#   multitail -CS apache /var/log/apache2/access.log
#   multitail -e ERROR /var/log/syslog

run() { multitail /var/log/syslog /var/log/auth.log; }
