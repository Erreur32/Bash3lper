#!/usr/bin/env bash
# title:    SUID / SGID scan
# desc:     List every setuid / setgid binary, flag the unusual ones
# requires: find
# install:  (built-in)
# tags:     audit,suid,sgid,permissions,intrusion
# doc: |
#   Walks every local filesystem (-xdev) for files with the SUID or SGID
#   bit set, then compares them against a list of well-known legitimate
#   ones (sudo, mount, ping, su, passwd, …). Anything outside that list
#   is flagged in red - those are the candidates worth investigating.
#
#   What's "unusual" here is heuristic: a custom binary that legitimately
#   needs SUID will also be flagged. Use the listing as a starting point,
#   not a verdict.
# examples:
#   find / -xdev \( -perm -4000 -o -perm -2000 \) -type f -print 2>/dev/null
#   ls -l $(find / -xdev -perm -4000 -type f 2>/dev/null)
#   sudo getcap -r / 2>/dev/null   # also check Linux capabilities

run() {
    local color=1
    [ -t 1 ] || color=0
    [ "${NO_COLOR-}" = "1" ] && color=0

    echo "  Scanning every local filesystem (this can take a few seconds)…"

    # Common legitimate setuid/setgid binaries on Debian-family systems.
    # Anything not in this set is flagged for review.
    local known='^/(usr/)?(s?bin)/(su|sudo|sudoedit|mount|umount|ping|ping6|chsh|chfn|gpasswd|newgrp|passwd|expiry|fusermount3?|pkexec|chage|crontab|wall|write|dotlockfile|ssh-agent|at|polkit-agent-helper-1|unix_chkpwd|pam_extrausers_chkpwd|pam_timestamp_check|usernetctl|umount[.]nfs.*|mount[.]nfs.*|sg|cgexec|cgclassify|cgrulesengd|opieinfo|opiepasswd|exim4|postdrop|postqueue|netreport|userhelper|consolehelper|Xorg[.]wrap)$'

    find / -xdev \( -perm -4000 -o -perm -2000 \) -type f -print 2>/dev/null \
      | sort \
      | awk -v c="$color" -v re="$known" '
            BEGIN {
                if (c) {
                    RST="\033[0m"; DIM="\033[2m"
                    OK="\033[38;5;46m"; BAD="\033[38;5;196m"
                }
            }
            {
                if ($0 ~ re) printf "  %s%s%s %s\n", DIM, "ok ", RST, $0
                else         printf "  %s%s%s %s%s%s\n", BAD, "?? ", RST, BAD, $0, RST
            }'

    echo
    echo "  Tip: also check Linux capabilities:  sudo getcap -r / 2>/dev/null"
}
