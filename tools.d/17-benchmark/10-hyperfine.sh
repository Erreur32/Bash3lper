#!/usr/bin/env bash
# title:    hyperfine
# desc:     Statistical benchmark of one or many commands
# requires: hyperfine
# install:  apt install hyperfine
# cmd:      hyperfine 'cmd1' 'cmd2'
# tags:     benchmark,perf,hyperfine,timing
# best:     yes
# doc: |
#   Runs each command N times (with warm-up), reports min/mean/max and
#   relative speedup when comparing several. Detects outliers automatically.
#
#   Useful flags:
#     -w, --warmup N         run N warm-up rounds (cache, JIT, …)
#     -m, --min-runs N       minimum number of timed runs (default 10)
#     -p, --prepare CMD      run CMD before each timed iteration
#     --cleanup CMD          run CMD after each iteration
#     -i, --ignore-failure   keep going even if a command exits non-zero
#     -L, --parameter-list NAME VAL[,VAL…]   sweep over a parameter
#     --export-json FILE     save raw timings (great for CI dashboards)
# examples:
#   hyperfine 'sleep 0.3'
#   hyperfine 'grep foo big.log' 'rg foo big.log'
#   hyperfine -L size 1G,5G,10G 'dd if=/dev/zero of=/tmp/x bs=1M count={size}'
#   hyperfine --export-json results.json 'make' 'ninja'

run() {
    local cmds
    echo "  Enter one or more commands to benchmark (one per line, empty to start)."
    local cmd args=()
    while :; do
        read -r -e -p "  > " cmd
        [ -z "$cmd" ] && break
        args+=("$cmd")
    done
    [ "${#args[@]}" -eq 0 ] && { echo "  cancelled"; return 0; }

    cmds=""
    for c in "${args[@]}"; do cmds+=" $(printf '%q' "$c")"; done
    run_traced "hyperfine --warmup 1 ${cmds}"
}
