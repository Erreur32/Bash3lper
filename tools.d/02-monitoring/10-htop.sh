#!/usr/bin/env bash
# title:    htop
# desc:     Interactive process viewer (de-facto top replacement)
# requires: htop
# install:  apt install htop
# tags:     cpu,memory,interactive,classic
# doc: |
#   Interactive ncurses process viewer. Sortable, filterable, colored,
#   tree view, signal sending without typing PIDs.
#
#   Keys:    F1 help   F2 setup   F3 search   F4 filter   F5 tree
#            F6 sort   F7/F8 nice  F9 kill   F10 quit
#            t       toggle tree
#            u       filter by user
#            H/K     hide user/kernel threads
#            /       incremental search
#   Quit:    q or F10
# examples:
#   htop
#   htop -u www-data        # only processes of one user
#   htop -p 1234,5678       # only specific PIDs
#   htop -d 20              # update delay (tenths of a second)

run() { htop; }
