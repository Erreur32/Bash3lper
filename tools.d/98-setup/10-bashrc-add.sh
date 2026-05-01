#!/usr/bin/env bash
# title:    Add to .bashrc
# desc:     Add bash3lper alias and PATH entry to ~/.bashrc
# requires: bash
# install:  (bundled)
# tags:     install,shell,bashrc
# doc: |
#   Appends an alias and PATH export to ~/.bashrc so `bash3lper` is on
#   PATH from any directory. Idempotent: skips if already present.
# examples:
#   echo 'alias bashelper="$PWD/bash3lper"' >> ~/.bashrc
#   echo 'export PATH=$PATH:'"$PWD" >> ~/.bashrc

run() {
    local rc="${HOME}/.bashrc"
    if grep -q 'Bash3lper' "$rc" 2>/dev/null; then
        echo "Already configured in $rc"
        return 0
    fi
    {
        echo ""
        echo "# Bash3lper"
        echo "alias bashelper=\"${BASH3LPER_ROOT}/bash3lper\""
        echo "export PATH=\$PATH:${BASH3LPER_ROOT}"
    } >> "$rc"
    echo "Added to $rc. Run: source $rc"
}
