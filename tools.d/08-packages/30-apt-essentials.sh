#!/usr/bin/env bash
# title:    Install essentials
# desc:     Curated install groups (monitoring, network, build, utils, security)
# requires: apt
# install:  (system)
# tags:     packages,apt,install,curated
# doc: |
#   Runs the bundled `bashelper_apt-dependencies.sh` which prompts before
#   installing each curated group.
# examples:
#   bash scripts/bashelper_apt-dependencies.sh

run() { "${BASH3LPER_ROOT}/scripts/bashelper_apt-dependencies.sh"; }
