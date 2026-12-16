#!/usr/bin/env bash
# title:    Remove from .bashrc
# desc:     Strip bash3lper-related lines from ~/.bashrc (with backup)
# requires: bash
# install:  (bundled)
# tags:     install,shell,bashrc,uninstall
# doc: |
#   Backs up ~/.bashrc to ~/.bashrc.bak, then removes only what "Add to
#   .bashrc" wrote: the block between "# >>> bash3lper >>>" and
#   "# <<< bash3lper <<<", or the 3 exact lines of the older format
#   ("# Bash3lper", its alias, its PATH export). Your own lines that
#   mention Bash3lper are kept. Run `source ~/.bashrc` afterwards.
# examples:
#   sed -i.bak '/^# >>> bash3lper >>>$/,/^# <<< bash3lper <<<$/d' ~/.bashrc

run() {
    local rc="${HOME}/.bashrc" tmp
    if ! grep -qxF -e '# >>> bash3lper >>>' -e '# Bash3lper' "$rc" 2>/dev/null; then
        echo "Nothing to remove (no block added by Bash3lper in $rc)"
        return 0
    fi
    cp -p -- "$rc" "${rc}.bak"
    tmp=$(mktemp) || return 1
    awk -v alias_line="alias bashelper=\"${BASH3LPER_ROOT}/bash3lper\"" \
        -v path_line="export PATH=\$PATH:${BASH3LPER_ROOT}" '
        $0 == "# >>> bash3lper >>>" { inblock = 1; next }
        inblock { if ($0 == "# <<< bash3lper <<<") inblock = 0; next }
        # Older format: header + the two lines it wrote, nothing else.
        $0 == "# Bash3lper" { legacy = 2; next }
        legacy > 0 && ($0 == alias_line || $0 == path_line) { legacy--; next }
        { legacy = 0; print }
    ' "$rc" > "$tmp" && cat "$tmp" > "$rc"
    rm -f -- "$tmp"
    echo "Removed. Backup at ${rc}.bak"
}
