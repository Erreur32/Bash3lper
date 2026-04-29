#!/usr/bin/env bash
# title:    tty-clock
# desc:     Big ASCII clock
# requires: tty-clock
# install:  apt install tty-clock
# tags:     fun,clock
# doc: |
#   Quick way to display the current time fullscreen on a terminal.
#   Press q or Ctrl-C to quit.
# examples:
#   tty-clock -csb -C 6           # centered, seconds, blink, color 6
#   tty-clock -t                  # 12-hour
#   tty-clock -a 100000           # update every 100 ms

run() { tty-clock -csbr -C 6; }
