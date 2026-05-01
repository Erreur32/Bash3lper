#!/usr/bin/env bash
# title:    Failed logins
# desc:     lastb -F (failed login attempts, root only) — colored
# requires: lastb
# install:  apt install util-linux
# tags:     security,users,audit,intrusion
# doc: |
#   Reads /var/log/btmp; needs root. Pair with fail2ban for active defense.
#   Wrapper colors USER (cyan), TTY (dim), source IP/host (red — every line
#   here is a failed attempt). If you're not root, you'll see "Permission
#   denied" — re-run with sudo.
# examples:
#   lastb -F | head -30
#   lastb -p now                  # currently failing
#   lastb -i                      # show source IPs
#   awk '{print $3}' <(lastb) | sort | uniq -c | sort -rn | head

run() {
    local color=1
    [ -t 1 ] || color=0
    [ "${NO_COLOR-}" = "1" ] && color=0

    if ! lastb -F 2>/dev/null | head -1 | grep -q .; then
        # lastb prints permission errors on stderr; surface a friendlier hint.
        if [ "$(id -u)" -ne 0 ]; then
            echo "  /var/log/btmp is root-only — re-run with sudo."
            return
        fi
    fi

    lastb -F 2>/dev/null | head -30 | awk -v c="$color" '
        BEGIN {
            if (c) {
                RST="\033[0m"; DIM="\033[2m"
                USR="\033[38;5;39m"; TTY="\033[2m"; IP="\033[38;5;196m"
            }
        }
        /^$/ { print; next }
        /btmp begins/ { printf "%s%s%s\n", DIM, $0, RST; next }
        {
            line=$0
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
