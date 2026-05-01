#!/usr/bin/env bash
# title:    iperf3
# desc:     Throughput TCP/UDP between two hosts (server + client)
# requires: iperf3
# install:  apt install iperf3
# cmd:      iperf3 -s   |   iperf3 -c HOST
# tags:     benchmark,network,iperf,throughput
# doc: |
#   Two roles:
#     [s] server — `iperf3 -s` (default port 5201). Runs until you Ctrl-C.
#     [c] client — `iperf3 -c HOST` connects and reports throughput.
#
#   On the client side this launcher offers a few flags:
#     -t SECS         test duration (default 10)
#     -P N            N parallel streams
#     -R              reverse: server sends, client receives
#     -u --bandwidth  switch to UDP at a given bitrate
#
#   For a quick LAN sanity check: server on host A, client on host B,
#   pick a 30s test. Anything below ~940 Mbit/s on a gigabit link points
#   to a cabling or NIC offload issue.
# examples:
#   iperf3 -s
#   iperf3 -c 10.0.0.1 -t 30 -P 4
#   iperf3 -c 10.0.0.1 -R                 # reverse direction
#   iperf3 -c 10.0.0.1 -u -b 100M         # UDP @ 100 Mbit/s

run() {
    local role
    echo "  Role: [s] server (this host listens)  [c] client (connect to a server)"
    read -r -p "  Pick [c]: " role; role="${role:-c}"
    case "$role" in
        s)
            run_traced "iperf3 -s"
            ;;
        c)
            local host duration parallel reverse
            read -r -p "  Server host/IP: " host
            [ -z "$host" ] && return 0
            read -r -p "  Duration in seconds [10]: " duration; duration="${duration:-10}"
            read -r -p "  Parallel streams [1]: " parallel;     parallel="${parallel:-1}"
            read -r -p "  Reverse direction (server→client)? [y/N]: " reverse
            local r=""; [ "${reverse,,}" = "y" ] && r=" -R"
            run_traced "$(printf 'iperf3 -c %q -t %q -P %q%s' "$host" "$duration" "$parallel" "$r")"
            ;;
        *) echo "  unknown role"; return 1 ;;
    esac
}
