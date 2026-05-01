#!/usr/bin/env bash
# title:    sudoers listing
# desc:     Who has sudo, with what rules, and where it's defined
# requires: bash
# install:  (built-in)
# tags:     audit,sudo,sudoers,permissions
# doc: |
#   Three views combined:
#     1. members of the `sudo`/`wheel`/`admin` groups (getent)
#     2. files under /etc/sudoers.d/ + /etc/sudoers (root-readable)
#     3. for each user with login shell: `sudo -l -U <user>` showing the
#        effective rules (non-interactive, no auth prompt)
#   Run as root to see the full picture; otherwise group memberships are
#   listed but the per-file content is skipped.
# examples:
#   getent group sudo
#   getent group wheel
#   sudo -l -U alice              # what alice is allowed to run
#   sudo visudo                   # safe edit (syntax-checks on save)
#   sudo cat /etc/sudoers.d/*

run() {
    echo "── Group membership ──"
    local g
    for g in sudo wheel admin; do
        local members; members=$(getent group "$g" 2>/dev/null | awk -F: '{print $4}')
        if [ -n "$members" ]; then
            printf "  %-8s  %s\n" "$g:" "$members"
        fi
    done

    echo
    echo "── /etc/sudoers files ──"
    if [ "$(id -u)" -eq 0 ]; then
        local f
        ls -l /etc/sudoers /etc/sudoers.d/* 2>/dev/null | sed 's/^/  /'
        echo
        echo "── Active rules (non-comment, non-default) ──"
        for f in /etc/sudoers /etc/sudoers.d/*; do
            [ -f "$f" ] || continue
            grep -E '^[^#]*ALL\s*=' "$f" 2>/dev/null | sed "s|^|$(basename "$f"):  |"
        done
    else
        echo "  (need root to read /etc/sudoers files)"
    fi

    echo
    echo "── Per-user effective rules ──"
    while IFS=: read -r user _ uid _ _ _ shell; do
        # Skip system/no-login accounts.
        case "$shell" in
            */nologin|*/false|"") continue ;;
        esac
        [ "$uid" -lt 1000 ] && [ "$user" != "root" ] && continue
        local rules
        rules=$(sudo -n -l -U "$user" 2>/dev/null | sed -n '/may run/,$p')
        if [ -n "$rules" ]; then
            echo "  ── $user ──"
            echo "$rules" | sed 's/^/    /'
        fi
    done < /etc/passwd
}
