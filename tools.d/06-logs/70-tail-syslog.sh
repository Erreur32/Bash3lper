#!/usr/bin/env bash
# title:    tail -f syslog
# desc:     Plain `tail -f /var/log/syslog`
# requires: tail
# install:  (built-in)
# tags:     logs,live,classic
# doc: |
#   The simplest live tail. Use journalctl -f on systemd-only setups where
#   /var/log/syslog isn't populated.
# examples:
#   tail -f /var/log/syslog
#   tail -F /var/log/syslog       # also reopens on rotate
#   tail -n 200 -f /var/log/syslog
#   tail -f /var/log/{syslog,auth.log}

# Debian 12+ no longer installs rsyslog by default: no /var/log/syslog.
# Fall back to the journal so the tool still does what it says.
run() {
    if [ -r /var/log/syslog ]; then
        tail -F /var/log/syslog
    else
        echo "  /var/log/syslog absent (no rsyslog): following the journal instead."
        journalctl -f
    fi
}
