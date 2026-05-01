#!/usr/bin/env bash
# title:    stress-ng
# desc:     CPU/IO/VM/disk stress test (great with monitoring side-by-side)
# requires: stress-ng
# install:  apt install stress-ng
# cmd:      stress-ng --cpu N --timeout 30s --metrics-brief
# tags:     benchmark,stress,cpu,io,memory,load
# doc: |
#   Successor of the classic `stress`, with hundreds of stressors and a
#   metrics summary at the end. Useful to:
#     • check thermals/throttling under sustained load
#     • verify system stability after kernel/driver upgrades
#     • generate predictable load while profiling another tool
#
#   Common stressors:
#     --cpu N             N CPU-bound workers
#     --vm  N             N memory-allocator workers
#     --io  N             N synchronous disk I/O workers
#     --hdd N             N file-write workers
#     --matrix N          dense matrix maths
#     --timeout DUR       stop after DUR (e.g. 30s, 5m)
#     --metrics-brief     condensed report at exit
#
#   Always set --timeout. Without it, stress-ng runs until killed.
# examples:
#   stress-ng --cpu 4 --timeout 30s --metrics-brief
#   stress-ng --vm 2 --vm-bytes 1G --timeout 1m
#   stress-ng --hdd 2 --hdd-bytes 2G --timeout 1m
#   stress-ng --cpu 0 --timeout 1m       # 0 = autodetect cores

run() {
    local class workers dur
    echo "  Stress class: [c] cpu  [v] vm  [d] disk-write  [m] matrix"
    read -r -p "  Pick [c]: " class; class="${class:-c}"
    read -r -p "  Workers [4]: " workers; workers="${workers:-4}"
    read -r -p "  Duration [30s]: " dur; dur="${dur:-30s}"

    local stressor=""
    case "$class" in
        c) stressor="--cpu $workers" ;;
        v) stressor="--vm $workers --vm-bytes 1G" ;;
        d) stressor="--hdd $workers --hdd-bytes 1G" ;;
        m) stressor="--matrix $workers" ;;
        *) echo "  unknown class"; return 1 ;;
    esac

    run_traced "$(printf 'stress-ng %s --timeout %q --metrics-brief' "$stressor" "$dur")"
}
