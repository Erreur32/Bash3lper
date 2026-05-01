#!/usr/bin/env bash
# title:    lynis audit system
# desc:     Full Lynis security audit (read-only)
# requires: lynis
# install:  apt install lynis
# cmd:      lynis audit system --quick
# tags:     audit,security,scan,hardening,lynis
# best:     yes
# doc: |
#   Runs the Lynis system audit: ~300 checks across boot loader, kernel,
#   authentication, networking, scheduled tasks, file permissions, malware
#   indicators, etc. Produces an actionable list of warnings + suggestions
#   plus a hardening index score (0-100).
#
#   This entry runs `--quick` (no interactive pause). For a deeper run:
#     sudo lynis audit system --pentest          # extra remote-host probes
#     sudo lynis audit system --quiet --report-file /tmp/lynis.dat
#
#   Logs and full report:
#     /var/log/lynis.log
#     /var/log/lynis-report.dat
# examples:
#   lynis audit system
#   lynis show details TEST-ID
#   lynis show suggestions
#   lynis update info

run() {
    if [ "$(id -u)" -ne 0 ]; then
        echo "  Lynis benefits massively from root. Re-run with sudo for full coverage."
    fi
    lynis audit system --quick
}
