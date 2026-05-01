#!/usr/bin/env bash
# title:    Fix Bash3lper perm.
# desc:     Reset ownership and rwX perms of the project tree
# requires: bash
# install:  (bundled)
# tags:     permissions,maintenance
# doc: |
#   Runs the bundled `bashelper_fix_owner.sh` (chown + chmod -R u=rwX,go=).
#   The capital X gives +x only to directories - files are left as-is.
# examples:
#   bash scripts/bashelper_fix_owner.sh

run() { "${BASH3LPER_ROOT}/scripts/bashelper_fix_owner.sh"; }
