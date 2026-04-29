#!/usr/bin/env bash
# title:    dmesg -T
# desc:     Kernel ring buffer with human timestamps
# requires: dmesg
# install:  apt install util-linux
# tags:     logs,kernel,boot
# doc: |
#   Kernel messages: hardware events, OOM, USB, disk errors. -T converts
#   timestamps to human-readable form.
# examples:
#   dmesg -T | less
#   dmesg -w                      # follow live
#   dmesg -T -l err,crit          # only errors
#   dmesg -T --facility=daemon

run() { dmesg -T | less; }
