#!/usr/bin/env bash
# title:    lsof open files
# desc:     List open files (and sockets) — paged
# requires: lsof
# install:  apt install lsof
# tags:     disk,files,sockets,process,diag
# doc: |
#   Lists open files, sockets, pipes per process. Good for "who holds this
#   file/port" investigations.
# examples:
#   lsof | less                   # everything
#   lsof -i :443                  # who listens on port 443
#   lsof -p 1234                  # files held by PID
#   lsof -u www-data              # by user
#   lsof +D /var/log              # under a directory
#   lsof -nP                      # no DNS, no port name resolution

run() { lsof | less; }
