#!/usr/bin/env bash
# title:    rcconf live
# desc:     Hybrid rcconf — toggle services enable/disable in a dialog TUI
# requires: dialog
# install:  apt install dialog
# tags:     services,systemd,sysv,rcconf,toggle,interactive
# doc: |
#   Wrapper around the bundled `scripts/bashelper_rcconflive.sh`. Builds a
#   full-screen `dialog` checklist of every service unit (systemd) or
#   /etc/init.d entry (sysv), with currently-enabled units listed first
#   (color-coded ON/OFF) so you can flip them with Space and apply with
#   Enter. The list refreshes automatically after each apply, so you stay
#   in the same loop.
#
#   How it works under the hood:
#     • detects systemd vs. sysv via `pidof systemd`
#     • systemd: `systemctl list-unit-files --type=service`
#                apply ⇒ systemctl enable / disable
#     • sysv:    iterates `/etc/init.d/*` + checks /etc/rc?.d/S* presence
#                apply ⇒ update-rc.d defaults / -f remove
#
#   Needs root because it changes the boot-time service set. Esc exits the
#   dialog cleanly.
# examples:
#   bashelper_rcconflive.sh
#   systemctl list-unit-files --type=service --state=enabled
#   sudo update-rc.d NAME defaults     # sysv enable
#   sudo update-rc.d -f NAME remove    # sysv disable

run() {
    if [ "$(id -u)" -ne 0 ]; then
        echo "  rcconf must enable/disable services — re-run as root."
        echo "  Tip: sudo bash3lper, or use the 'Grant sudo' entry first."
        return 1
    fi
    "${BASH3LPER_ROOT}/scripts/bashelper_rcconflive.sh"
}
