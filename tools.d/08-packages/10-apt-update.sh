#!/usr/bin/env bash
# title:    apt update
# desc:     Refresh package lists and show upgradable packages
# requires: apt
# install:  (system)
# tags:     packages,apt,update,debian
# doc: |
#   Refreshes APT index; does NOT install anything. Pair with apt upgrade.
# examples:
#   apt update
#   apt list --upgradable
#   apt-cache policy NAME         # see candidate / available versions

run() {
    apt update
    echo
    echo "── upgradable ──"
    apt list --upgradable -a 2>/dev/null
}
