#!/usr/bin/env bash
# title:    ss listening
# desc:     Listening TCP/UDP sockets with PID (modern netstat)
# requires: ss
# install:  apt install iproute2
# tags:     network,sockets,ports,diag
# doc: |
#   `ss` from iproute2 replaces `netstat`. Way faster and gives PID/program
#   without -p workarounds.
# examples:
#   ss -tulpn                     # listening tcp/udp + PID
#   ss -tan                       # all tcp, numeric
#   ss -s                         # summary (counts per family)
#   ss -tp state established      # established TCP
#   ss -K dst 1.2.3.4             # kill matching sockets (root)

run() { ss -tulpn; }
