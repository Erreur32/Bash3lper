#!/usr/bin/env bash
# title:    List timers
# desc:     systemd timers — when each one fires next, what it triggers
# requires: systemctl
# install:  (systemd)
# tags:     systemd,timers,cron,scheduled
# doc: |
#   The systemd equivalent of `crontab -l`, system-wide. Shows each timer
#   unit, its next/last activation and the unit it activates.
#   `--all` includes inactive timers too.
# examples:
#   systemctl list-timers --all --no-pager
#   systemctl status TIMER.timer
#   systemctl cat TIMER.timer            # show schedule definition
#   journalctl -u TIMER.service          # logs of the activated job

run() { systemctl list-timers --all --no-pager; }
