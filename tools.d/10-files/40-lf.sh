#!/usr/bin/env bash
# title:    lf
# desc:     Ranger-like file manager in Go (single binary, fast)
# requires: lf
# install:  apt install lf
# tags:     files,manager,interactive,vim,preview,go
# doc: |
#   Inspired by ranger but rewritten in Go: single static binary, much faster
#   startup, simpler config (~/.config/lf/lfrc).
#
#   Keys:    h j k l       navigate
#            gg / G        top / bottom
#            <space>       (un)select       u   unselect-all
#            d             cut              y   yank        p   paste
#            r             rename           D   delete
#            i             page             e   edit
#            $             shell            !   shell with file
#            :command      ex-mode          q   quit
# examples:
#   lf                                # current dir
#   lf -last-dir-path /tmp/lf-cwd     # quit-and-cd integration
#   lf -doc                           # show all settings/commands

run() { lf; }
