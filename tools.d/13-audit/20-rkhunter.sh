#!/usr/bin/env bash
# title:    rkhunter / chkrootkit
# desc:     Scan for rootkits, backdoors and known local exploits
# requires: bash
# install:  apt install rkhunter chkrootkit
# cmd:      rkhunter --check --skip-keypress  ||  chkrootkit
# tags:     audit,rootkit,malware,scan,intrusion
# doc: |
#   Two complementary scanners:
#     • rkhunter   - file/dir signatures, known rootkit hashes, suspicious
#                    network ports, hidden processes, tampered binaries
#     • chkrootkit - heuristics-based, faster, less noisy, fewer false +
#
#   This entry runs whichever is installed (rkhunter first; chkrootkit as
#   a secondary scan if you want both). For rkhunter, refresh the
#   signature DB occasionally:
#     sudo rkhunter --update
#     sudo rkhunter --propupd     # baseline known-good after a clean install
# examples:
#   rkhunter --check --skip-keypress --report-warnings-only
#   chkrootkit -q
#   sudo rkhunter --propupd

run() {
    if [ "$(id -u)" -ne 0 ]; then
        echo "  These scanners need root to read every binary they audit."
    fi
    local ran=0
    if command -v rkhunter >/dev/null 2>&1; then
        echo "── rkhunter ──"
        rkhunter --check --skip-keypress --report-warnings-only
        ran=1
    fi
    if command -v chkrootkit >/dev/null 2>&1; then
        echo
        echo "── chkrootkit ──"
        chkrootkit -q
        ran=1
    fi
    if [ "$ran" = 0 ]; then
        echo "  Neither rkhunter nor chkrootkit is installed."
        echo "  apt install rkhunter chkrootkit"
        return 1
    fi
}
