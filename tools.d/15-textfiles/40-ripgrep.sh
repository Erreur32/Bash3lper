#!/usr/bin/env bash
# title:    ripgrep (rg)
# desc:     Recursive grep, faster, .gitignore-aware, by default
# requires: rg
# install:  apt install ripgrep
# cmd:      rg PATTERN PATH
# tags:     text,files,grep,ripgrep,search
# best:     yes
# doc: |
#   The Rust grep replacement. Defaults that matter:
#     • respects .gitignore / .ignore / .rgignore by default
#     • skips binary files (use -a to disable)
#     • multi-thread, MUCH faster than grep -r
#
#   Common flags:
#     -i                 case-insensitive
#     -S                 smart-case (lowercase=insensitive, mixed=sensitive)
#     -w                 whole word
#     -t TYPE            restrict to language type (`rg --type-list`)
#     -F                 fixed strings (no regex)
#     -A N / -B N / -C N after / before / context lines
#     --hidden -uu       walk dotfiles + ignore .gitignore (full search)
#     -l                 just print matching files
#     -c                 just count matches per file
#     --json             machine-readable output
# examples:
#   rg "TODO" src/
#   rg -i 'connection refused' /var/log
#   rg -t rust 'fn main'
#   rg --hidden -uu 'password' /etc

run() {
    local pat path
    read -r -p "  Pattern: " pat
    [ -z "$pat" ] && return 0
    read -r -e -p "  Path [.]: " path
    path="${path:-.}"
    path="${path/#\~/$HOME}"
    run_traced "$(printf 'rg --color=always %q %q' "$pat" "$path")"
}
