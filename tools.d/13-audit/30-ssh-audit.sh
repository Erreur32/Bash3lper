#!/usr/bin/env bash
# title:    SSH server audit
# desc:     sshd_config effective settings + ssh-audit recommendations
# requires: sshd
# install:  apt install openssh-server  (optional: ssh-audit)
# cmd:      sshd -T  &&  ssh-audit localhost
# tags:     audit,ssh,sshd,hardening,security
# doc: |
#   Two complementary views:
#     1. `sshd -T` dumps the *effective* sshd config (after Match blocks),
#        so you see what's really applied - not just what's in the file.
#        We highlight the most security-relevant directives.
#     2. `ssh-audit localhost` scans key exchanges, ciphers, MACs, host
#        keys and rates every algorithm (recommended / weak / deprecated).
#        Falls back gracefully if ssh-audit is not installed.
# examples:
#   sshd -T | grep -Ei 'permitroot|passwordauth|x11|maxauth|protocol'
#   sudo sshd -T -C user=alice,host=h,addr=1.2.3.4   # simulate a Match
#   ssh-audit -p 22 localhost
#   sudo sshd -t                                     # config syntax check

run() {
    if [ "$(id -u)" -ne 0 ]; then
        echo "  sshd -T needs root to read /etc/ssh/sshd_config. Re-run as sudo."
        return 1
    fi

    echo "── Effective sshd config (key directives) ──"
    sshd -T 2>/dev/null | awk '
        BEGIN { IGNORECASE=1 }
        /^(permitrootlogin|passwordauthentication|pubkeyauthentication|
            challengeresponseauthentication|kbdinteractiveauthentication|
            x11forwarding|allowtcpforwarding|allowagentforwarding|
            permitemptypasswords|usepam|maxauthtries|maxsessions|
            clientaliveinterval|clientalivecountmax|loginGraceTime|
            allowusers|allowgroups|denyusers|denygroups|
            ciphers|macs|kexalgorithms|hostkeyalgorithms|protocol|port|
            listenaddress)\b/ {
            printf "  %s\n", $0
        }'
    echo
    echo "── Full count of directives ──"
    sshd -T 2>/dev/null | wc -l | xargs printf "  %s lines in effective config\n"

    echo
    if command -v ssh-audit >/dev/null 2>&1; then
        echo "── ssh-audit ──"
        ssh-audit localhost 2>&1 || true
    else
        echo "  ssh-audit not installed (apt install ssh-audit) - skipping algo audit."
    fi
}
