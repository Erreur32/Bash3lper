#!/usr/bin/env bash
# title:    ncdu
# desc:     Interactive disk usage analyzer (ncurses du)
# requires: ncdu
# install:  apt install ncdu
# tags:     disk,usage,interactive,navigate
# best:     yes
# doc: |
#   ncurses TUI to navigate directories sorted by size. Lets you delete
#   in-place. Best tool to track down "where did my GB go?".
#
#   Keys: ↑↓ navigate · Enter descend · → inside · ← back · d delete
#         n by name · s by size · g show graph · q quit
# examples:
#   ncdu -x /                     # default: don't cross filesystem boundaries
#   ncdu /                        # include every mount (slow, noisy)
#   ncdu -o snapshot.ncdu /var    # snapshot mode
#   ncdu -f snapshot.ncdu         # browse a snapshot

run() { ncdu -x /; }
