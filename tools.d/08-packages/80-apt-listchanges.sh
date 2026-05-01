#!/usr/bin/env bash
# title:    apt-listchanges
# desc:     Show changelogs for queued upgrades before you apt upgrade
# requires: apt-listchanges
# install:  apt install apt-listchanges
# cmd:      apt-listchanges --apt --frontend=text
# tags:     packages,upgrade,changelog,review
# doc: |
#   Reads the package list that `apt upgrade` would install and prints
#   their NEWS.Debian + changelog entries since the currently installed
#   version. Lets you spot ABI breaks, behaviour changes or post-install
#   actions before pulling the trigger.
#
#   Two modes:
#     • Manual review - what this entry runs, against the cached package list
#     • Automatic    - once enabled in /etc/apt/listchanges.conf, apt itself
#                      will pause to show you the changelog at upgrade time
# examples:
#   apt-listchanges --apt --frontend=text
#   apt-listchanges --since=1week ALL                 # broader window
#   sudo dpkg-reconfigure apt-listchanges             # tweak config
#   sudo apt-listchanges --frontend=pager /var/cache/apt/archives/*.deb

run() {
    if [ "$(id -u)" -ne 0 ]; then
        echo "  Reading apt cache may need root. Re-run as sudo if you see permission errors."
    fi
    # `--apt` reads the same package set apt would upgrade right now.
    apt-listchanges --apt --frontend=text 2>&1 || {
        echo "  Tip: run 'sudo apt update' first so the changelog cache is current."
    }
}
