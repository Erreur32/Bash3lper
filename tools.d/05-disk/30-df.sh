#!/usr/bin/env bash
# title:    df -hT
# desc:     Mounted filesystems with type and free space
# requires: df
# install:  (built-in)
# tags:     disk,filesystems,info
# doc: |
#   Plain `df`; -h human-readable, -T show fs type, -i for inodes.
# examples:
#   df -hT
#   df -i                         # inode usage
#   df -hT --total                # add a sum row
#   df --output=source,fstype,size,used,avail,pcent,target

run() { df -hT; }
