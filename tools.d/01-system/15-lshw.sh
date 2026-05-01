#!/usr/bin/env bash
# title:    Hardware (lshw)
# desc:     Detailed hardware tree (CPU, memory, disks, NICs, USB, PCI)
# requires: lshw
# install:  apt install lshw
# cmd:      lshw -short
# tags:     system,hardware,lshw,info,inventory
# doc: |
#   Walks /sys, /proc, DMI/SMBIOS, PCI and USB to build a hardware tree.
#   This launcher offers four canned views:
#     [s] short        - compact summary (most readable)
#     [d] disk         - storage only (model, FW, capacity, partitions)
#     [n] network      - NICs, drivers, link state, MAC
#     [c] cpu+memory   - CPU model + DIMM slots and capacity
#     [a] all          - full tree (huge, paged through less)
#
#   Run as root to surface every detail (DMI/SMBIOS quotes, serial numbers,
#   firmware revisions). As a regular user, lshw warns and hides some
#   fields.
# examples:
#   lshw -short
#   lshw -class disk
#   lshw -class network
#   lshw -json | jq          # machine-readable, pipe-friendly
#   lshw -html > hw.html     # share-friendly report

run() {
    local view
    echo "  Views: [s] short   [d] disk   [n] network   [c] cpu+memory   [a] all"
    read -r -p "  Pick [s]: " view; view="${view:-s}"

    local sudo_prefix=""
    if [ "$(id -u)" -ne 0 ]; then
        sudo_prefix="sudo "
        echo "  (running via sudo to expose every field)"
    fi

    case "$view" in
        s)  run_traced "${sudo_prefix}lshw -short" ;;
        d)  run_traced "${sudo_prefix}lshw -class disk -class storage" ;;
        n)  run_traced "${sudo_prefix}lshw -class network" ;;
        c)  run_traced "${sudo_prefix}lshw -class processor -class memory" ;;
        a)  run_traced "${sudo_prefix}lshw | less -R" ;;
        *)  echo "  unknown view"; return 1 ;;
    esac
}
