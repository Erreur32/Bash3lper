#!/usr/bin/env bash
# title:    apt upgrade
# desc:     Upgrade all packages, prune leftovers
# requires: apt
# install:  (system)
# tags:     packages,apt,upgrade,debian
# doc: |
#   Runs the full upgrade flow non-destructively in this order:
#   `apt update → upgrade → full-upgrade → autoremove → autoclean`.
#   Aborts on the first failure.
# examples:
#   apt update && apt -y upgrade
#   apt -y full-upgrade           # may remove packages
#   apt -y autoremove
#   apt -y autoclean              # remove obsolete .debs from cache
#   apt --simulate upgrade        # dry-run

run() {
    set -e
    apt update
    apt upgrade
    apt full-upgrade
    apt autoremove
    apt autoclean
}
