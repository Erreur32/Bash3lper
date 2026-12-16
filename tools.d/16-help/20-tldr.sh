#!/usr/bin/env bash
# title:    tldr
# desc:     Community examples for any command, no scrolling through 30 KB of man
# requires: tldr
# install:  apt install tealdeer
# cmd:      tldr COMMAND
# tags:     help,docs,tldr,examples,reference
# doc: |
#   Short, example-driven cheatsheets. Where `man rsync` is 4000 lines,
#   `tldr rsync` is the 5 commands you actually use, with explanations.
#
#   First-time setup (once, ~5 MB):
#     tldr --update
#
#   Useful flags:
#     -u, --update           refresh the local cache
#     -p, --platform NAME    linux | osx | windows | sunos
#     -L, --language LANG    fr | de | es | …
#     --list                 list every page available
#     -s, --search QUERY     full-text search across pages
# examples:
#   tldr rsync
#   tldr -L fr tar
#   tldr --search 'compress'
#   tldr --update

run() {
    local cmd
    read -r -p "  Command name: " cmd
    [ -z "$cmd" ] && return 0
    run_traced "$(printf 'tldr %q' "$cmd")"
}
