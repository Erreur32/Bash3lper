#!/usr/bin/env bash
# title:    Monitor32 -a
# desc:     Bash3lper consolidated dashboard (system+net+disk+services)
# requires: bash
# install:  (bundled)
# tags:     system,info,dashboard,bundled
# doc: |
#   Wrapper around the bundled `scripts/bashelper_Monitor32.sh -a` which
#   prints a one-shot snapshot of system, load, CPU, memory, network,
#   ping, disks, services and temperatures.
# examples:
#   bashelper_Monitor32.sh -a       # everything
#   bashelper_Monitor32.sh -s       # system only
#   bashelper_Monitor32.sh -e       # services only
#   bashelper_Monitor32.sh -t       # temperatures

run() { "${BASH3LPER_ROOT}/scripts/bashelper_Monitor32.sh" -a; }
