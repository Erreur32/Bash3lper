#!/usr/bin/env bash
# title:    gtop
# desc:     Graphical (charts) terminal monitor (Node.js)
# requires: gtop
# install:  npm install -g gtop
# tags:     cpu,memory,disk,network,interactive,nodejs
# doc: |
#   Bar/line charts for CPU, memory, swap, network and disk in the terminal.
#   Distributed via npm.
#
#   Keys:    p   sort by cpu    m   sort by mem    q   quit
# examples:
#   gtop

run() { gtop; }
