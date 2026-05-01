#!/usr/bin/env bash
# title:    Last logins
# desc:     last -F (recent successful logins) - colored
# requires: last
# install:  apt install util-linux
# tags:     security,users,audit
# doc: |
#   Shows /var/log/wtmp. Use lastlog for one-line-per-user summary.
#   This wrapper colors USER (cyan), TTY (dim), FROM/IP (yellow),
#   "still logged in" (green) and reboot/shutdown rows (orange).
# examples:
#   last -F | head -30
#   last -p now                   # currently logged in
#   last -p 2024-01-01            # who was logged in at that time
#   lastlog                       # latest per user

run() {
    local color=1
    [ -t 1 ] || color=0
    [ "${NO_COLOR-}" = "1" ] && color=0

    last -F 2>/dev/null | head -30 | awk -v c="$color" '
        BEGIN {
            if (c) {
                RST="\033[0m"; DIM="\033[2m"
                USR="\033[38;5;39m"; TTY="\033[2m"; IP="\033[38;5;226m"
                OK="\033[38;5;46m"; ORG="\033[38;5;208m"; BAD="\033[38;5;196m"
            }
        }
        /^$/ { print; next }
        /wtmp begins/ { printf "%s%s%s\n", DIM, $0, RST; next }
        /^reboot|^shutdown/ {
            printf "%s%s%s\n", ORG, $0, RST; next
        }
        {
            line=$0
            # Color "still logged in" / "down"  / "crash"
            gsub(/still logged in/, OK"still logged in"RST, line)
            gsub(/  down  /,         BAD"  down  "RST,        line)
            gsub(/gone - no logout/, BAD"gone - no logout"RST, line)
            # Color the first token (user) and 2nd (tty).
            split($0, f, /[ \t]+/)
            user=f[1]; tty=f[2]; host=f[3]
            sub(user, USR user RST, line)
            sub(tty,  TTY tty  RST, line)
            if (host ~ /^([0-9]+\.){3}[0-9]+$/ || host ~ /:/ || host ~ /[a-zA-Z]/) {
                sub(host, IP host RST, line)
            }
            print line
        }'
}
