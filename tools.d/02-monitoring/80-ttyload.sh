#!/usr/bin/env bash
# title:    ttyload
# desc:     Color graph of system load averages over time
# requires: ttyload
# install:  apt install ttyload
# tags:     load,history,interactive
# doc: |
#   Plots 1/5/15 min load averages as a moving graph. Press q to quit.
# examples:
#   ttyload
#   ttyload -m                    # monochrome

run() { ttyload; }
