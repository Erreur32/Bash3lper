#!/usr/bin/env bash
# title:    Who is online
# desc:     Currently logged-in users (TTY, login time, source)
# requires: who
# install:  (built-in)
# tags:     system,users,session
# doc: |
#   `who` lists active sessions; add -H for headers, -a for everything,
#   -b for last boot, -r for runlevel.
# examples:
#   who -H                # with column headers
#   who -a                # everything (including boot time)
#   w                     # who + what each user is doing

run() { who -H; }
