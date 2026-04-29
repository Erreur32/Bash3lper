#!/usr/bin/env bash
# title:    Glances
# desc:     Cross-platform Python monitor (CPU/mem/disk/net/sensors/docker)
# requires: glances
# install:  apt install glances
# tags:     cpu,memory,network,disk,sensors,interactive,web
# doc: |
#   Single tool aggregating most monitoring info. Can also expose a web
#   server or REST API for remote scraping.
#
#   Keys:    1     toggle per-cpu view    2  toggle ip
#            d     toggle disk i/o        n  toggle network
#            s     toggle sensors         f  toggle filesystem
#            /     filter processes       q  quit
# examples:
#   glances
#   glances -w                # web server on :61208
#   glances -s -B 0.0.0.0     # server mode (listen for clients)
#   glances -c HOST           # client mode, connect to a server
#   glances --export csv --export-csv-file out.csv

run() { glances; }
