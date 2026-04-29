#!/usr/bin/env bash
# title:    ufw status
# desc:     Uncomplicated firewall status (verbose)
# requires: ufw
# install:  apt install ufw
# tags:     security,firewall,iptables
# doc: |
#   ufw is a friendly front-end to nftables/iptables. Verbose output shows
#   default policies and per-rule counters.
# examples:
#   ufw status verbose
#   ufw status numbered           # rule numbers, useful for `delete N`
#   ufw allow 22/tcp
#   ufw deny from 1.2.3.4
#   ufw delete N
#   ufw reload

run() { ufw status verbose; }
