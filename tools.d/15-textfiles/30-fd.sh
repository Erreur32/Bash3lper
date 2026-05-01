#!/usr/bin/env bash
# title:    fd
# desc:     Fast file finder, sane regex defaults, .gitignore-aware
# requires: bash
# install:  apt install fd-find
# cmd:      fd PATTERN PATH
# tags:     text,files,find,fd,search
# doc: |
#   On Debian the binary is `fdfind` (collision with another package).
#   This entry resolves both.
#
#   Useful flags:
#     -H, --hidden               include dotfiles
#     -I, --no-ignore            ignore .gitignore / .fdignore
#     -t f|d|l|x                 file / dir / symlink / executable
#     -e EXT                     restrict to extension
#     -E PATTERN                 exclude
#     -x CMD                     exec on each result (parallel)
#     -d N                       max depth
# examples:
#   fd '\.conf$' /etc
#   fd -t f -e log /var/log
#   fd -H -I '\.gitignore'
#   fd '\.tmp$' -x rm           # delete every match

# Debian renamed fd → fdfind. Some users symlink it back to ~/.local/bin/fd.
_fd_resolve() {
    if   command -v fd     >/dev/null 2>&1; then command -v fd
    elif command -v fdfind >/dev/null 2>&1; then command -v fdfind
    else return 1
    fi
}

run() {
    local bin pat path
    if ! bin=$(_fd_resolve); then
        echo "  fd not installed. apt install fd-find"
        return 1
    fi
    read -r -p "  Pattern (regex): " pat
    [ -z "$pat" ] && return 0
    read -r -e -p "  Path [.]: " path
    path="${path:-.}"
    path="${path/#\~/$HOME}"
    run_traced "$(printf '%q %q %q' "$bin" "$pat" "$path")"
}
