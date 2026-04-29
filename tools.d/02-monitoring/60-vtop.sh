#!/usr/bin/env bash
# title:    vtop
# desc:     Activity Monitor for the terminal (Node.js)
# requires: vtop
# install:  npm install -g vtop
# tags:     cpu,memory,interactive,nodejs
# doc: |
#   Process list and CPU/memory graphs. Less actively maintained than btop
#   but keyboard-only navigation works well over SSH.
#
#   Keys:    j/k arrow up/down   dd   kill highlighted process   q   quit
# examples:
#   vtop
#   vtop --theme parallax

run() { vtop; }
