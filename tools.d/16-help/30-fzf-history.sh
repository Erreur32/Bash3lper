#!/usr/bin/env bash
# title:    fzf history
# desc:     Fuzzy-search your full ~/.bash_history; copy or re-run
# requires: fzf
# install:  apt install fzf
# cmd:      history | fzf
# tags:     help,history,fzf,shell,bash
# doc: |
#   fzf-powered scroll back through every command you've ever typed in
#   bash. The launcher reads ~/.bash_history (or $HISTFILE) directly so
#   it works even when run as a sub-shell that doesn't share history.
#
#   On the result you can:
#     • Enter             print the command (Bash3lper traces it)
#     • Ctrl-Y            yank to clipboard if xclip/xsel is installed
#     • Esc               cancel
#
#   Tip: bind this to Ctrl-R in your shell once you're hooked:
#     # ~/.bashrc
#     [ -f /usr/share/doc/fzf/examples/key-bindings.bash ] && \
#       source /usr/share/doc/fzf/examples/key-bindings.bash
# examples:
#   history | fzf
#   tac ~/.bash_history | awk '!seen[$0]++' | fzf

run() {
    local hist_file picked
    hist_file="${HISTFILE:-$HOME/.bash_history}"
    if [ ! -r "$hist_file" ]; then
        echo "  no readable history file at $hist_file"
        return 1
    fi
    # Reverse + dedupe so the most recent unique command is at the top.
    picked=$(tac "$hist_file" 2>/dev/null \
        | awk '!seen[$0]++' \
        | fzf --prompt="hist> " \
              --header="Enter=trace command  Ctrl-Y=yank to clipboard  Esc=quit" \
              --bind='ctrl-y:execute-silent(echo -n {} | (xclip -selection clipboard 2>/dev/null || xsel -ib 2>/dev/null))+abort')
    [ -z "$picked" ] && return 0
    echo
    echo "  Selected:"
    printf '  %s\n' "$picked"
}
