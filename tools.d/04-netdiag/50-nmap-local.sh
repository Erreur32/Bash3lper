#!/usr/bin/env bash
# title:    nmap localhost
# desc:     Quick port scan of the local machine
# requires: nmap
# install:  apt install nmap
# tags:     network,ports,scan,security,diag
# doc: |
#   Scans local listening ports. For remote scans, prefer running nmap
#   directly with appropriate flags (and authorization).
# examples:
#   nmap localhost                # default 1k common ports
#   nmap -p- localhost            # all 65535 ports
#   nmap -sV -sC localhost        # version detection + default scripts
#   nmap -p 22,80,443 host        # specific ports
#   nmap -sn 192.168.1.0/24       # ping sweep on a subnet

run() { nmap localhost; }
