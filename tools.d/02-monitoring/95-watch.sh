#!/usr/bin/env bash
# title:    watch
# desc:     Run a command periodically, refresh the screen each tick (procps)
# requires: watch
# install:  apt install procps
# cmd:      watch -n 2 <command>
# tags:     monitoring,watch,refresh,periodic
# doc: |
#   The classic. For diff highlighting + time-machine, prefer the [i] viddy
#   entry; `watch` is here for minimal environments where the tiniest
#   procps build is the only thing available.
#
#   Useful flags:
#     -n SEC     refresh interval (default 2)
#     -d         highlight differences between ticks
#     -t         no header (more screen for the command)
#     -c         interpret ANSI color codes in the output
#     -p         precise interval (account for command runtime)
#     -x         no shell wrapping (skip `sh -c`)
# examples:
#   watch -n 1 'ss -tnH state established | wc -l'
#   watch -d 'systemctl --no-pager status nginx'
#   watch -c 'ls --color=always /var/log'

run() {
    local cmd interval diff
    read -r -e -p "  Command to watch: " cmd
    [ -z "$cmd" ] && return 0
    read -r -p "  Refresh interval in seconds [2]: " interval
    interval="${interval:-2}"
    read -r -p "  Highlight differences? [Y/n]: " diff
    [ "${diff,,}" = "n" ] && diff="" || diff="-d"
    # %q keeps pipes, ; and && inside the watched command (watch runs it
    # with sh -c) instead of letting our own eval interpret them.
    run_traced "$(printf 'watch %s -c -n %q -- %q' "$diff" "$interval" "$cmd")"
}
