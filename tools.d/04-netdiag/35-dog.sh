#!/usr/bin/env bash
# title:    dog
# desc:     DNS lookup with colors + JSON, friendlier than dig
# requires: dog
# install:  (not packaged in Debian 13, see https://github.com/ogham/dog/releases)
# cmd:      dog NAME [TYPE]
# tags:     netdiag,dns,dog,resolve
# doc: |
#   Drop-in replacement for `dig` from the eza/exa author. Coloured
#   output, sane defaults, JSON when you ask. By default queries A
#   records over UDP via /etc/resolv.conf.
#
#   Useful flags:
#     -t TYPE              record type (A, AAAA, MX, TXT, SRV, …)
#     -n SERVER            use a specific resolver (e.g. 1.1.1.1, 8.8.8.8)
#     -T                   force TCP
#     -S                   short answer (just the data)
#     -J                   JSON output
#     -t any               every record type at once
# examples:
#   dog example.com
#   dog example.com MX
#   dog -n 1.1.1.1 example.com
#   dog -J example.com TXT          # JSON output

run() {
    local name type server
    read -r -p "  Name (e.g. example.com): " name
    [ -z "$name" ] && return 0
    read -r -p "  Type [A]: " type;     type="${type:-A}"
    read -r -p "  Resolver [system]: " server
    if [ -n "$server" ]; then
        run_traced "$(printf 'dog -n %q %q %q' "$server" "$name" "$type")"
    else
        run_traced "$(printf 'dog %q %q' "$name" "$type")"
    fi
}
