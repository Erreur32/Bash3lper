#!/usr/bin/env bash
# title:    lsof open files
# desc:     List open files (and sockets) - human SIZE, colored, paged
# requires: lsof
# install:  apt install lsof bat
# tags:     disk,files,sockets,process,diag
# doc: |
#   Lists open files, sockets, pipes per process. Good for "who holds this
#   file/port" investigations.
#
#   This wrapper runs `lsof -wnP` (no warnings, no DNS, no port-name lookup)
#   so it's faster and silent on permission errors. The SIZE/OFF column is
#   humanized (K/M/G), the rest re-aligned via `column -t`, and the output
#   is piped to `bat -l conf -p` for syntax-aware coloring (or `less -R`
#   when bat is missing).
# examples:
#   lsof -wnP 2>/dev/null | bat -l conf -p              # quiet + colored
#   lsof -wnP -i :443                                   # who listens on 443
#   lsof -wnP -p 1234                                   # files held by PID
#   lsof -wnP -u www-data                               # by user
#   lsof -wnP +D /var/log                               # under a directory

run() {
    local -a pager
    if   command -v bat    >/dev/null 2>&1; then pager=(bat    -l conf -p --paging=always)
    elif command -v batcat >/dev/null 2>&1; then pager=(batcat -l conf -p --paging=always)
    else                                          pager=(less -R)
    fi

    # -w  silence warnings (e.g. /proc races)
    # -n  no DNS  → faster, no resolver errors
    # -P  no port name lookup → /etc/services-independent
    # 2>/dev/null swallows the residual "Permission denied" lines on /proc.
    lsof -wnP 2>/dev/null \
      | awk 'NR==1 { print; next }
             {
                 # SIZE/OFF is column 7. Numeric → humanize; "0tNNN" offsets stay.
                 if ($7 ~ /^[0-9]+$/ && $7+0 >= 1024) {
                     v=$7+0; split("B K M G T P", u); i=1
                     while (v>=1024 && i<6) { v/=1024; i++ }
                     $7 = sprintf("%.1f%s", v, u[i])
                 }
                 print
             }' \
      | column -t \
      | "${pager[@]}"
}
