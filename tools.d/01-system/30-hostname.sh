#!/usr/bin/env bash
# title:    Hostname & DNS
# desc:     Local name, FQDN, IPs, DNS servers
# requires: hostname
# install:  (built-in)
# tags:     system,info,network,dns
# doc: |
#   Shows short and fully qualified hostname, all bound IPv4 addresses, and
#   nameservers from /etc/resolv.conf.
# examples:
#   hostname -s           # short name
#   hostname -f           # FQDN
#   hostname -I           # all IPs (preferred over -i which can return 127.0.1.1)
#   resolvectl status     # systemd-resolved status

run() {
    echo "Short  : $(hostname -s)"
    echo "FQDN   : $(hostname -f 2>/dev/null || echo n/a)"
    echo "Domain : $(hostname -d 2>/dev/null || echo n/a)"
    echo "IPs    : $(hostname -I 2>/dev/null || hostname -i)"
    echo
    echo "── DNS servers ──"
    awk '/^nameserver/ {print $2}' /etc/resolv.conf 2>/dev/null
}
