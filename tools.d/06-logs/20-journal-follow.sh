#!/usr/bin/env bash
# title:    journalctl -f
# desc:     Follow systemd journal live (Ctrl-C to stop)
# requires: journalctl
# install:  (systemd)
# tags:     logs,systemd,journal,live
# doc: |
#   Live tail. Combine with -u to scope to a service.
# examples:
#   journalctl -f
#   journalctl -fu nginx
#   journalctl -f -p warning      # only warnings or worse
#   journalctl -f --no-hostname

run() { journalctl -f; }
