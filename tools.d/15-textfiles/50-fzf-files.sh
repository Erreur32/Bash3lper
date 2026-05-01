#!/usr/bin/env bash
# title:    fzf files
# desc:     Pick a file with fuzzy search + bat preview
# requires: fzf
# install:  apt install fzf
# cmd:      fd | fzf --preview 'bat --color=always {}'
# tags:     text,files,fuzzy,fzf,find,interactive
# doc: |
#   Drops you into an interactive fuzzy-finder rooted at the directory
#   you pick. Files come from fd if installed (faster, .gitignore-aware),
#   otherwise from `find`. Selected file is shown in fullscreen via bat.
#
#   fzf keys:
#     ↑ ↓ / Ctrl-J Ctrl-K   move
#     /                      enter typing mode
#     Tab                    multi-select (Enter prints all)
#     Ctrl-/                 toggle preview pane
#     Esc / Ctrl-C           cancel
# examples:
#   fzf
#   fd | fzf --preview 'bat --color=always {}'
#   find /etc -type f | fzf

run() {
    local root
    read -r -e -p "  Search root [.]: " root
    root="${root:-.}"
    root="${root/#\~/$HOME}"
    [ -d "$root" ] || { echo "  not a directory: $root"; return 1; }

    # Pick a file lister and a previewer with sensible fallbacks.
    local lister bat
    if   command -v fd     >/dev/null 2>&1; then lister="fd --type f --hidden --exclude .git . $(printf '%q' "$root")"
    elif command -v fdfind >/dev/null 2>&1; then lister="fdfind --type f --hidden --exclude .git . $(printf '%q' "$root")"
    else                                          lister="find $(printf '%q' "$root") -type f"
    fi
    if   command -v bat    >/dev/null 2>&1; then bat="bat --color=always --style=numbers --paging=never"
    elif command -v batcat >/dev/null 2>&1; then bat="batcat --color=always --style=numbers --paging=never"
    else                                          bat="cat"
    fi

    local sel
    sel=$(eval "$lister" 2>/dev/null \
            | fzf --multi \
                  --prompt="file> " \
                  --header="Tab=multi  Enter=view  Esc=quit  Ctrl-/=toggle preview" \
                  --preview="$bat {}" \
                  --preview-window=right:60%:wrap)
    [ -z "$sel" ] && return 0

    local f
    while IFS= read -r f; do
        [ -z "$f" ] && continue
        echo "── $f ──"
        eval "$bat $(printf '%q' "$f")"
        echo
    done <<<"$sel"
}
