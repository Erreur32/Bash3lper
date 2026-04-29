#!/usr/bin/env bash
# title:    duf
# desc:     Pretty `df` replacement, colored, grouped
# requires: duf
# install:  apt install duf
# tags:     disk,filesystems,info
# doc: |
#   Replaces `df -h` with a sorted, colored, grouped table that distinguishes
#   local/network/special filesystems.
# examples:
#   duf
#   duf --only local              # exclude tmpfs/network
#   duf --hide-mp /run            # hide some mountpoints
#   duf --json                    # machine-readable

run() { duf; }
