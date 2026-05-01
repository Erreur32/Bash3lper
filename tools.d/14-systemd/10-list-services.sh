#!/usr/bin/env bash
# title:    List services
# desc:     Running and enabled service units, side-by-side
# requires: systemctl
# install:  (systemd)
# tags:     systemd,services,units,list
# doc: |
#   Two reports:
#     • Running     - `systemctl list-units --type=service --state=running`
#     • Enabled     - `systemctl list-unit-files --type=service --state=enabled`
#   The intersection (enabled AND running) is your normal steady state.
#   An enabled service that's not running is worth investigating.
# examples:
#   systemctl list-units --type=service --state=running
#   systemctl list-unit-files --type=service --state=enabled
#   systemctl status NAME.service
#   systemctl cat NAME.service                 # show unit file

run() {
    echo "── Running services ──"
    systemctl list-units --type=service --state=running --no-pager --no-legend \
        | awk '{printf "  %-40s %s\n", $1, $4}'
    echo
    echo "── Enabled at boot ──"
    systemctl list-unit-files --type=service --state=enabled --no-pager --no-legend \
        | awk '{printf "  %-40s %s\n", $1, $2}'
}
