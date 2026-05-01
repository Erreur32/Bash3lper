#!/usr/bin/env bash
# title:    bat
# desc:     Syntax highlighting + git diff markers + line numbers
# requires: bash
# install:  apt install bat
# cmd:      bat FILE
# tags:     text,files,view,syntax,bat,batcat
# best:     yes
# doc: |
#   Drop-in cat replacement: syntax highlighting, line numbers, git diff
#   gutter, paging, themes. On Debian the binary is renamed `batcat` to
#   avoid colliding with bacula-console-bat - this entry resolves both.
#
#   Common flags:
#     -p, --plain               no decorations (raw highlight)
#     -A, --show-all            show non-printable chars (like cat -A)
#     -n, --number              line numbers only (no header)
#     --diff                    only show lines around git diffs
#     --paging=never            no pager
#     --theme=THEME             pick a theme (`bat --list-themes`)
#     -l, --language LANG       force a syntax (`bat --list-languages`)
# examples:
#   bat /etc/nginx/nginx.conf
#   bat --diff src/file.go
#   bat -A /etc/hosts            # reveal hidden chars
#   bat --list-themes | head

# Resolve bat or Debian-renamed batcat.
_bat_resolve() {
    if   command -v bat    >/dev/null 2>&1; then command -v bat
    elif command -v batcat >/dev/null 2>&1; then command -v batcat
    else return 1
    fi
}

run() {
    local bin file
    if ! bin=$(_bat_resolve); then
        echo "  bat not installed. apt install bat"
        return 1
    fi
    read -r -e -p "  File to view: " file
    [ -z "$file" ] && return 0
    file="${file/#\~/$HOME}"
    [ -e "$file" ] || { echo "  not found: $file"; return 1; }
    run_traced "$(printf '%q %q' "$bin" "$file")"
}
