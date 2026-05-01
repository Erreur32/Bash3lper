#!/usr/bin/env bash
# title:    fio
# desc:     Sequential and random read/write throughput + IOPS
# requires: fio
# install:  apt install fio
# cmd:      fio --name=test --filename=PATH/test --size=1G --rw=randread
# tags:     benchmark,disk,io,iops,fio
# doc: |
#   The reference disk benchmarker. This launcher offers four canned
#   profiles run against a 1 GiB temp file:
#     [r]  random read     — IOPS-bound (DBs, browsing)
#     [w]  random write    — IOPS-bound (write workloads)
#     [s]  sequential read — throughput (large file scans)
#     [S]  sequential write— throughput (backups, ingest)
#
#   Each run uses libaio, queue depth 32, 4 KiB blocks, direct I/O.
#   The test file is created in the directory you pick, then deleted
#   automatically when the run finishes.
#
#   Direct I/O (`--direct=1`) bypasses the page cache so numbers reflect
#   the disk, not RAM. Don't run on a path you care about: writes are
#   destructive within the test file.
# examples:
#   fio --name=t --filename=/tmp/t --size=1G --rw=randread --bs=4k \
#       --direct=1 --ioengine=libaio --iodepth=32 --runtime=30 --time_based \
#       --group_reporting

run() {
    local kind dir size rw bs cmd
    echo "  [r] random read  [w] random write  [s] seq read  [S] seq write"
    read -r -p "  Profile [r]: " kind; kind="${kind:-r}"
    read -r -e -p "  Test directory [/tmp]: " dir
    dir="${dir:-/tmp}"; dir="${dir/#\~/$HOME}"
    read -r -p "  Test file size [1G]: " size; size="${size:-1G}"

    case "$kind" in
        r)  rw=randread;  bs=4k  ;;
        w)  rw=randwrite; bs=4k  ;;
        s)  rw=read;      bs=1M  ;;
        S)  rw=write;     bs=1M  ;;
        *)  echo "  unknown profile"; return 1 ;;
    esac

    local file="$dir/.bash3lper-fio-test"
    cmd=$(printf 'fio --name=bash3lper --filename=%q --size=%q --rw=%s --bs=%s --direct=1 --ioengine=libaio --iodepth=32 --runtime=30 --time_based --group_reporting' \
        "$file" "$size" "$rw" "$bs")
    run_traced "$cmd"
    rm -f -- "$file"
}
