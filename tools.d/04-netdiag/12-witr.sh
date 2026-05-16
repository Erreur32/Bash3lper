#!/usr/bin/env bash
# title:    witr port owner
# desc:     "Who is on this port?" - PID + process name for a given TCP/UDP port
# requires: witr
# install:  curl -fsSL https://raw.githubusercontent.com/pranshuparmar/witr/main/install.sh | bash
# cmd:      witr <port>
# tags:     network,ports,pid,process,diag
# doc: |
#   witr ("what is the running ...") prints the PID and process name owning a
#   given port. Lighter than `ss -tulpn | grep :<port>` when you just want
#   "who's holding 8080 again?".
# examples:
#   witr 8080
#   witr 22
#   sudo witr 80                 # root sees PIDs of other users' sockets

run() {
    local port
    printf '  Port to inspect (TCP/UDP): '
    read -r port
    [ -z "$port" ] && { echo "  no port given."; return 1; }
    if ! [[ "$port" =~ ^[0-9]+$ ]] || [ "$port" -lt 1 ] || [ "$port" -gt 65535 ]; then
        echo "  invalid port: $port"
        return 1
    fi
    if [ "$(id -u)" -ne 0 ]; then
        echo "  Note: run as root to see PIDs owned by other users."
    fi
    witr "$port"
}
