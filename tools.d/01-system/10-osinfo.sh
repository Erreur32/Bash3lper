#!/usr/bin/env bash
# title:    OS info
# desc:     Kernel, distro release, hardware platform
# requires: uname
# install:  (built-in)
# tags:     system,info,kernel
# doc: |
#   Show OS, kernel, distribution release info. Combines `uname -a` and
#   `lsb_release -a` (or /etc/os-release fallback).
# examples:
#   uname -a
#   uname -r              # kernel version only
#   lsb_release -a        # distro release info (Debian/Ubuntu)
#   cat /etc/os-release   # systemd-style release info

run() {
    echo "── uname ──"
    uname -a
    echo
    echo "── distribution ──"
    if command -v lsb_release >/dev/null 2>&1; then
        lsb_release -a 2>/dev/null
    elif [ -r /etc/os-release ]; then
        cat /etc/os-release
    else
        echo "no distribution info available"
    fi
}
