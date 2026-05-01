#!/usr/bin/env bash
# title:    bottom (btm)
# desc:     Modern top with widgets - CPU, RAM, net, disks, GPU, process tree
# requires: btm
# install:  apt install bottom
# cmd:      btm
# tags:     monitoring,top,bottom,btm,tui,dashboard
# doc: |
#   Often called the "best top in 2026". Layout is widget-based and
#   keyboard-driven; you can swap, resize and customise via config.
#
#   Default keybindings (in app):
#     q              quit
#     ?              help / cheatsheet
#     k / dd         kill selected process
#     /              search processes
#     %              toggle %CPU vs. raw
#     t              tree mode
#     Ctrl-R         reset graphs
#     <space>        freeze
#
#   Useful flags:
#     -b, --basic            no graphs, table-only mode
#     -t, --tree             start in tree mode
#     -p, --process          process widget at start
#     --battery              add a battery widget
#     -g                     group processes by name
# examples:
#   btm
#   btm -t                   # tree mode
#   btm -b                   # text-only (no graphs)
#   btm --rate 250           # 250 ms refresh

run() { btm; }
