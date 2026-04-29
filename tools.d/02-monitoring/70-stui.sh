#!/usr/bin/env bash
# title:    s-tui
# desc:     Stress-Terminal UI — CPU temperature, frequency and power graphs
# requires: s-tui
# install:  apt install s-tui
# tags:     cpu,temperature,power,interactive,benchmark
# doc: |
#   Live graphs of CPU frequency, utilization, temperature and power.
#   Built-in stress-test mode (requires `stress-ng` or `stress`).
#
#   Modes:   Monitor (default) / Stress / FIRESTARTER (CPU power burner)
# examples:
#   s-tui
#   s-tui --csv                       # log to .s-tui.csv
#   s-tui --t_thresh 90               # high-temp alert threshold

run() { s-tui; }
