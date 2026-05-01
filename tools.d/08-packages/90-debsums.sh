#!/usr/bin/env bash
# title:    debsums integrity check
# desc:     Detect modified or missing files from installed .deb packages
# requires: debsums
# install:  apt install debsums
# cmd:      debsums -c
# tags:     packages,integrity,security,audit,debsums
# doc: |
#   Compares every file shipped by an installed package against its
#   recorded md5sum. Useful to spot:
#     • config files that drifted from the package default
#     • files modified outside dpkg (manual edits, intrusion)
#     • packages that ship without checksums (--all-missing)
#
#   `-c` prints only the differences (silent when nothing is wrong).
#   Run as root for the most reliable read coverage.
# examples:
#   debsums -c                       # changed/missing files
#   debsums -ce                      # restrict to /etc files only
#   debsums --all-missing            # packages without checksums
#   debsums -s                       # silent: exit 0 = clean

run() {
    if [ "$(id -u)" -ne 0 ]; then
        echo "  debsums reads protected files — re-run with sudo for full coverage."
    fi
    echo "  Scanning… (silent output = nothing to report)"
    debsums -c
    local rc=$?
    if [ "$rc" -eq 0 ]; then
        echo "  No drift detected."
    fi
    return $rc
}
