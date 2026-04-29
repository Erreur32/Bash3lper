#!/usr/bin/env bash
# title:    w
# desc:     Active sessions and what each user is running
# requires: w
# install:  apt install procps
# tags:     users,sessions,activity
# doc: |
#   Combines `who` with the running command of each session and load avg.
# examples:
#   w
#   w -h                          # no header (scriptable)
#   w -i                          # show IP instead of hostname
#   w USER                        # only one user

run() { w; }
