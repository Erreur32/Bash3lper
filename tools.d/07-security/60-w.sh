#!/usr/bin/env bash
# title:    w
# desc:     Active sessions and what each user is running - colored
# requires: w
# install:  apt install procps
# tags:     users,sessions,activity
# doc: |
#   Combines `who` with the running command of each session and load avg.
#   Wrapper colors header (orange), USER (cyan), FROM/IP (yellow), WHAT (green).
# examples:
#   w
#   w -h                          # no header (scriptable)
#   w -i                          # show IP instead of hostname
#   w USER                        # only one user

run() {
    local color=1
    [ -t 1 ] || color=0
    [ "${NO_COLOR-}" = "1" ] && color=0

    w 2>/dev/null | awk -v c="$color" '
        BEGIN {
            if (c) {
                RST="\033[0m"; DIM="\033[2m"
                HDR="\033[1;38;5;208m"; USR="\033[38;5;39m"
                IP="\033[38;5;226m"; WHAT="\033[38;5;46m"
            }
        }
        # First line: load average summary  → orange bold.
        NR==1 { printf "%s%s%s\n", HDR, $0, RST; next }
        # Column header line.
        NR==2 { printf "%s%s%s\n", DIM, $0, RST; next }
        {
            # USER TTY FROM LOGIN@ IDLE JCPU PCPU WHAT...
            line=$0
            user=$1; from=$3
            sub(user, USR user RST, line)
            if (from != "-" && from != "") {
                # only first occurrence
                sub(from, IP from RST, line)
            }
            # Highlight WHAT - last-ish field block. We grab from $8 onward.
            what=""
            for (i=8; i<=NF; i++) what = (what ? what " " $i : $i)
            if (what != "") {
                # escape regex special chars in `what` before sub()
                pat=what
                gsub(/[][\\^$.*+?(){}|]/, "\\\\&", pat)
                sub(pat, WHAT what RST, line)
            }
            print line
        }'
}
