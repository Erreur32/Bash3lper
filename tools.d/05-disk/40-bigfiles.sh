#!/usr/bin/env bash
# title:    Big files in /var/log
# desc:     Top 10 largest files under /var/log
# requires: find
# install:  (built-in)
# tags:     disk,logs,find
# doc: |
#   Quick triage of disk-eating logs. Adapt path or limit as needed.
# examples:
#   find /var/log -type f -printf '%s %p\n' | sort -nr | head -20
#   du -ahx / 2>/dev/null | sort -rh | head -20    # whole rootfs top 20
#   find / -size +100M -xdev 2>/dev/null           # any file > 100M

run() {
    find /var/log -type f -printf '%s\t%p\n' 2>/dev/null \
      | sort -nr | head -10 \
      | awk 'BEGIN{print "  size\tpath"} {printf "  %.1fM\t%s\n", $1/1024/1024, $2}'
}
