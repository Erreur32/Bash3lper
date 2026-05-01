#!/usr/bin/env bash
# title:    eza
# desc:     ls with icons, git status, tree mode, colored types
# requires: eza
# install:  apt install eza
# cmd:      eza --git --long --header --icons
# tags:     text,files,ls,eza,list
# doc: |
#   Maintained fork of `exa`. Extras worth knowing:
#     -l --long              long listing
#     -a --all               include dotfiles
#     -h --header            column headers
#     --git                  per-file git status (M, ?, !, +)
#     --icons                Nerd Font glyphs (need a NF terminal)
#     -T --tree              tree view
#     -L N --level N         tree depth
#     -s size|name|modified  sort key
#     --no-permissions       slim columns
# examples:
#   eza --git --long --header --icons
#   eza -T -L 2                  # tree, 2 levels
#   eza -la --git
#   eza --sort=size -l           # biggest first

run() {
    local target
    read -r -e -p "  Path [.]: " target
    target="${target:-.}"
    target="${target/#\~/$HOME}"
    run_traced "$(printf 'eza --git --long --header --icons %q' "$target")"
}
