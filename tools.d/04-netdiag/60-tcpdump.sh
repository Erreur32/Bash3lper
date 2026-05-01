#!/usr/bin/env bash
# title:    tcpdump 50 packets
# desc:     Capture and decode 50 packets on the active interface
# requires: tcpdump
# install:  apt install tcpdump
# tags:     network,capture,packets,diag,security
# doc: |
#   Packet sniffer. Filter syntax is BPF (`man pcap-filter`).
#   This launcher captures 50 packets then exits - adjust below if needed.
# examples:
#   tcpdump -i eth0 -n -c 50
#   tcpdump -i any port 443
#   tcpdump -i eth0 'host 1.2.3.4 and not port 22'
#   tcpdump -w out.pcap -i eth0   # write to file (open with wireshark)
#   tcpdump -r out.pcap -A        # read pcap, ASCII payload

run() { run_traced "$(printf 'tcpdump -i %q -n -c 50' "$(detect_iface)")"; }
