#!/usr/bin/env bash
# title:    broot
# desc:     Tree-based fuzzy navigator with preview (Rust)
# requires: broot
# install:  apt install broot
# tags:     files,manager,fuzzy,tree,rust,interactive
# doc: |
#   Different paradigm: shows a fuzzy-filtered tree of the dir, lets you
#   apply verbs (open, rename, copy, ...). Pairs well with `br` shell hook
#   for quit-and-cd.
#
#   Keys:    type to filter             Tab  cycle results
#            Enter   verb-default       Esc  cancel
#            :rm/:cp/:mv/:mkdir         (verbs)
#            ?       help               q    quit
# examples:
#   broot                       # current dir
#   broot -hi                   # show hidden + ignored
#   broot --sizes               # display sizes
#   br                          # alias from `broot --install` (does cd on quit)

run() { broot; }
