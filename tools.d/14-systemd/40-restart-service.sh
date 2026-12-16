#!/usr/bin/env bash
# title:    Restart a service
# desc:     Pick a unit and restart it (with confirmation + post-status)
# requires: systemctl
# install:  (systemd)
# tags:     systemd,services,restart,ops
# doc: |
#   Interactive restart that protects against typos:
#     1. autocompletes from the loaded units (with fzf if installed)
#     2. shows the unit's current state
#     3. RE-ASKS for the unit name to confirm - no double-tap "y" footgun
#     4. runs `systemctl restart NAME`
#     5. prints the resulting status
#
#   Needs root (or polkit) for system units; user units work without sudo.
# examples:
#   systemctl restart NAME.service
#   systemctl status NAME.service
#   systemctl reload NAME.service          # graceful, when supported
#   journalctl -u NAME.service -n 50 --no-pager

run() {
    local unit confirm

    if command -v fzf >/dev/null 2>&1; then
        # --plain: without it, failed units start with a ● and awk picked that.
        unit=$(systemctl list-units --type=service --no-pager --no-legend --plain \
                | awk '{print $1}' \
                | fzf --prompt="restart> " --height=40% --reverse \
                      --preview='systemctl status {} 2>/dev/null | head -25')
    else
        echo "  Type the unit name (e.g. nginx.service)."
        read -r -p "  Unit: " unit
    fi
    [ -z "$unit" ] && { echo "  cancelled"; return 0; }

    echo
    echo "── Current state of $unit ──"
    systemctl status --no-pager -- "$unit" 2>&1 | head -10

    echo
    echo "  About to run: systemctl restart $unit"
    read -r -p "  Re-type the unit name to confirm: " confirm
    if [ "$confirm" != "$unit" ]; then
        echo "  names differ - aborted."
        return 1
    fi

    if [ "$(id -u)" -ne 0 ]; then
        sudo systemctl restart -- "$unit"
    else
        systemctl restart -- "$unit"
    fi
    local rc=$?

    echo
    echo "── Status after restart ──"
    systemctl status --no-pager -- "$unit" 2>&1 | head -15
    return $rc
}
