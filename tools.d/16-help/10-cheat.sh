#!/usr/bin/env bash
# title:    cheat
# desc:     Curated + personal cheatsheets, searchable from the CLI
# requires: cheat
# install:  (not packaged in Debian 13, see https://github.com/cheat/cheat/releases)
# cmd:      cheat TOPIC
# tags:     help,docs,cheat,reference
# best:     yes
# doc: |
#   Two layers:
#     1. `cheat-cheatsheets` - community-curated topics (tar, awk, sshd, …)
#     2. ~/.config/cheat/cheatsheets/personal - your own snippets, edit
#        with `cheat -e TOPIC`
#
#   Useful flags:
#     -l, --list             list every cheatsheet
#     -s, --search QUERY     full-text search
#     -e, --edit TOPIC       open the topic in $EDITOR
#     -t, --tag TAG          filter by tag
#     -p, --path             show file path of TOPIC
# examples:
#   cheat tar
#   cheat -l                       # list all
#   cheat -s 'systemd'             # full-text search
#   cheat -e mybackup              # edit/create personal sheet

run() {
    local topic
    read -r -p "  Topic (empty = list all): " topic
    if [ -z "$topic" ]; then
        run_traced "cheat -l"
    else
        run_traced "$(printf 'cheat %q' "$topic")"
    fi
}
