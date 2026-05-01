#!/usr/bin/env bash
# title:    Remove from .bashrc
# desc:     Strip bash3lper-related lines from ~/.bashrc (with backup)
# requires: bash
# install:  (bundled)
# tags:     install,shell,bashrc,uninstall
# doc: |
#   Backs up ~/.bashrc → ~/.bashrc.bak then deletes lines containing
#   "Bash3lper". Run `source ~/.bashrc` (or open a new shell) afterwards.
# examples:
#   sed -i.bak '/Bash3lper/d' ~/.bashrc

run() {
    local rc="${HOME}/.bashrc"
    if ! grep -q 'Bash3lper' "$rc" 2>/dev/null; then
        echo "Nothing to remove (no Bash3lper lines in $rc)"
        return 0
    fi
    cp "$rc" "${rc}.bak"
    sed -i '/Bash3lper/d' "$rc"
    echo "Removed. Backup at ${rc}.bak"
}
