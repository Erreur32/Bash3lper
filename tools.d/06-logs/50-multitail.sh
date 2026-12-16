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

# Debian 12+ no longer installs rsyslog by default: syslog/auth.log may be
# missing. Use the files that exist, else follow the journal in multitail.
run() {
    local f files=()
    for f in /var/log/syslog /var/log/auth.log; do
        [ -r "$f" ] && files+=("$f")
    done
    if [ "${#files[@]}" -gt 0 ]; then
        multitail "${files[@]}"
    else
        echo "  /var/log/syslog and auth.log absent (no rsyslog): showing the journal."
        multitail -l "journalctl -f -n 100"
    fi
}
