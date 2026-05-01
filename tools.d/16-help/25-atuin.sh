#!/usr/bin/env bash
# title:    atuin
# desc:     Magical shell history - SQLite-backed, fuzzy, optional sync
# requires: atuin
# install:  curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh
# cmd:      atuin search -i
# tags:     help,history,atuin,shell,search,sync
# doc: |
#   atuin (https://docs.atuin.sh) replaces your shell history with a
#   SQLite-backed log + a fuzzy interactive search UI. Beats `Ctrl-R`:
#     • full-text search across every command you have ever typed
#     • per-host / per-session / per-cwd filters
#     • execution duration + exit code recorded
#     • optional end-to-end encrypted sync between machines
#
#   First-time setup (3 commands, 30 seconds):
#     # 1. install (official one-liner)
#     curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh
#     # 2. wire it into bash so up-arrow / Ctrl-R use atuin
#     echo 'eval "$(atuin init bash)"' >> ~/.bashrc
#     # 3. import everything you already have
#     atuin import auto
#
#   Optional sync setup (skip if you don't want a server):
#     atuin register -u USER -e MAIL -p 'PWD'   # public sync.atuin.sh
#     atuin login    -u USER                    # on every other host
#     atuin sync                                # push/pull
#
#   Useful atuin commands:
#     atuin search -i               # interactive TUI (this entry runs it)
#     atuin search "git push"       # text search (no UI)
#     atuin stats                   # top commands + last week summary
#     atuin history list            # raw dump
#     atuin import auto             # re-import bash/zsh/fish history
#     atuin server start            # run your own sync server (rare)
# examples:
#   atuin search -i
#   atuin search --cwd "$(pwd)" docker
#   atuin stats

run() {
    if ! command -v atuin >/dev/null 2>&1; then
        echo "  atuin not installed."
        echo "  Run the official one-liner:"
        echo "    curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh"
        echo "  Then wire it into bash and import existing history:"
        echo "    echo 'eval \"\$(atuin init bash)\"' >> ~/.bashrc && atuin import auto"
        return 1
    fi

    # First-run hint: empty history means the user has not imported yet.
    if [ "$(atuin history list 2>/dev/null | wc -l)" = "0" ]; then
        echo "  History is empty - import your existing shell history once:"
        echo "    atuin import auto"
        echo
    fi

    atuin search -i
}
