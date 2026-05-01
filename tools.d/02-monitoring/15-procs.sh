#!/usr/bin/env bash
# title:    procs
# desc:     ps with columns aligned, colors, and per-PID extras
# requires: procs
# install:  cargo install procs  ||  https://github.com/dalance/procs/releases
# cmd:      procs
# tags:     monitoring,ps,procs,processes
# doc: |
#   Same niche as `ps`, with: colored columns, fixed alignment, /proc
#   extras (TCP/UDP ports, threads, docker), pager built in, fzf-style
#   search. Updates the column set per your config (~/.config/procs/).
#
#   Useful flags:
#     -t, --tree                 tree view
#     -W, --watch SEC            live refresh
#     -i, --insensitive          case-insensitive search
#     --sortd KEY / --sorta KEY  sort desc / asc by column
#     --or QUERY                 add an OR filter
# examples:
#   procs
#   procs nginx                  # filter by name
#   procs -t                     # tree
#   procs --sortd cpu | head     # heaviest CPU consumers

run() {
    local query
    read -r -p "  Filter (substring or PID, empty for all): " query
    if [ -z "$query" ]; then
        run_traced "procs"
    else
        run_traced "$(printf 'procs %q' "$query")"
    fi
}
