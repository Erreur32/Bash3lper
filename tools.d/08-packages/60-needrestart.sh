#!/usr/bin/env bash
# title:    needrestart
# desc:     Which services need restart after libs/kernel were upgraded
# requires: needrestart
# install:  apt install needrestart
# cmd:      needrestart -r l
# tags:     packages,upgrade,restart,services,kernel
# doc: |
#   Scans running processes against current shared libs and the running
#   kernel; reports anything still mapping a now-deleted file (i.e.
#   anything that was upgraded under it). Default mode here is `-r l`:
#     • -r l   list-only - never asks to restart, never restarts anything
#   Use this after `apt upgrade` to know what to bounce manually.
# examples:
#   needrestart -r l                      # list-only
#   needrestart -r a                      # auto-restart safe units
#   needrestart -k -r l                   # kernel check only (no services)
#   needrestart -p                        # nagios-style one-line output

# Plain `-r l` runs every check (services + kernel). Adding -k would limit it
# to the kernel check only, and services needing a restart would never show.
run() { needrestart -r l; }
