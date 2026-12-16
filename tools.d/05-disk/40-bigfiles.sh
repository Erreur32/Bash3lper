#!/usr/bin/env bash
# title:    Big files in /var/log
# desc:     Top 10 largest files under /var/log - sized & colored
# requires: find
# install:  (built-in)
# tags:     disk,logs,find
# doc: |
#   Quick triage of disk-eating logs. Sizes humanized (K/M/G), rows colored
#   by severity: green ≤100 MiB, yellow ≥100 MiB, red ≥1 GiB.
#   Honors NO_COLOR=1.
# examples:
#   find /var/log -type f -printf '%s %p\n' | sort -nr | head -20

run() {
    local color=1
    [ -t 1 ] || color=0
    [ "${NO_COLOR-}" = "1" ] && color=0

    find /var/log -type f -printf '%s\t%p\n' 2>/dev/null \
      | sort -nr | head -10 \
      | awk -F'\t' -v c="$color" '
            BEGIN {
                if (c) {
                    RST="\033[0m"; DIM="\033[2m"; HDR="\033[1;38;5;208m"
                    OK="\033[38;5;46m"; WARN="\033[38;5;226m"; BAD="\033[38;5;196m"
                    PATHC="\033[38;5;255m"
                }
                printf "%s  %-10s %s%s\n", HDR, "size", "path", RST
                printf "%s  %s%s\n", DIM, "─────────────────────────────────────────────", RST
            }
            {
                bytes=$1; path=$2
                split("B K M G T", u, " "); v=bytes; i=1   # explicit sep: FS is a tab
                while (v>=1024 && i<5) { v/=1024; i++ }
                size=sprintf("%.1f%s", v, u[i])
                col=OK
                if      (bytes >= 1024*1024*1024) col=BAD   # >= 1 GiB
                else if (bytes >= 100*1024*1024)  col=WARN  # >= 100 MiB
                printf "  %s%-10s%s %s%s%s\n", col, size, RST, PATHC, path, RST
            }'
}
