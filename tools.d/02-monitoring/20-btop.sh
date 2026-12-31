#!/usr/bin/env bash
# title:    btop
# desc:     Modern resource monitor (CPU/RAM/disk/net/proc) - C++ successor of bpytop
# requires: btop
# install:  apt install btop
# tags:     cpu,memory,disk,network,interactive
# best:     yes
# doc: |
#   Full-screen TUI monitor with mouse support, themes and graphs. Same author
#   as bashtop and bpytop; this is the latest, fastest reimplementation in C++.
#
#   Keys:    Esc  menu       q   quit       + -  tree depth
#            f    filter     t   tree       e    expand process
#            p    cpu sort   m   mem sort   o    options
# examples:
#   btop
#   btop --utf-force        # force unicode glyphs
#   btop -p 0               # load preset 0
#   btop --debug            # write debug log to ~/.config/btop/btop.log

run() { btop; }
