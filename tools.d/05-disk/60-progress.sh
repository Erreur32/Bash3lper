#!/usr/bin/env bash
# title:    progress
# desc:     Coreutils progress watcher - cp / mv / dd / tar / gzip etc.
# requires: progress
# install:  apt install progress
# cmd:      progress -w
# tags:     disk,progress,cp,mv,dd,tar,monitor
# doc: |
#   Watches active coreutils-style processes (cp, mv, dd, tar, cat, gzip,
#   bzip2, xz, partclone, rsync, ...) and prints their throughput + ETA
#   by reading /proc/PID/fd to figure out current offset and total size.
#
#   Useful flags:
#     -w        wait mode - keep polling, redraw every cycle (live)
#     -m        monitor mode - exit when no tracked process is running
#     -W SEC    wait SEC then re-check (default 0.5)
#     -p PID    follow ONLY this PID
#     -c CMD    follow only matching commands (repeatable)
#     -q        quiet - just write a one-shot snapshot
# examples:
#   progress -w
#   progress -w -c rsync               # rsync transfers only
#   progress -w -c dd                  # follow that big dd
#   progress -p 1234

run() { progress -w; }
