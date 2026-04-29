#!/usr/bin/env bash
# title:    Grant sudo (Bash3lper)
# desc:     Allow a non-root user to run bash3lper via sudo (add/del/list)
# requires: visudo
# install:  apt install sudo
# tags:     security,sudo,users,permissions,access
# doc: |
#   Wrapper around `scripts/bashelper_grant-sudo.sh`. Drops a strict
#   /etc/sudoers.d/bash3lper-<user> rule (validated with visudo -cf, perm
#   0440) so the named user can run only the bash3lper entry point with
#   sudo. NOPASSWD by default; use "--ask" to require a password.
#
#   Use case: you logged in as `debian32`, did `sudo ./bash3lper`, sudo
#   refused with "user is not allowed to execute"  — run this as root once
#   to whitelist the user.
#
#   Manage from the shell:
#     bashelper_grant-sudo.sh add <user>            # grant (NOPASSWD)
#     bashelper_grant-sudo.sh add <user> --ask      # grant (require pw)
#     bashelper_grant-sudo.sh del <user>            # revoke
#     bashelper_grant-sudo.sh list                  # list current grants
#
#   The rule limits sudo to bash3lper ONLY — it does not give a general
#   sudo shell. Removing the file in /etc/sudoers.d/ revokes access.
# examples:
#   bashelper_grant-sudo.sh                         # interactive
#   bashelper_grant-sudo.sh add alice               # NOPASSWD
#   bashelper_grant-sudo.sh add bob --ask           # ask password
#   bashelper_grant-sudo.sh list
#   sudo -l -U alice                                # verify

run() { "${BASH3LPER_ROOT}/scripts/bashelper_grant-sudo.sh"; }
