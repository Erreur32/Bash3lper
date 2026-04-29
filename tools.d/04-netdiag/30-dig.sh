#!/usr/bin/env bash
# title:    dig
# desc:     DNS lookup tool (BIND utilities)
# requires: dig
# install:  apt install dnsutils
# cmd:      dig <name> [TYPE]
# tags:     network,dns,diag
# doc: |
#   Powerful DNS query tool. Supports any record type, custom servers, DNSSEC.
# examples:
#   dig example.com               # default A record
#   dig example.com MX            # MX records
#   dig +short example.com        # value-only
#   dig @8.8.8.8 example.com      # query a specific resolver
#   dig +trace example.com        # follow delegations from root
#   dig -x 1.2.3.4                # reverse DNS
#   dig +dnssec example.com       # DNSSEC RRs

run() {
    local name
    read -r -p "  Name (optionally TYPE): " name
    [ -z "$name" ] && return
    # User input is split deliberately so they can pass "example.com MX".
    run_traced "dig $name"
}
