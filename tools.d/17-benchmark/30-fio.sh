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
#     [r]  random read     - IOPS-bound (DBs, browsing)
#     [w]  random write    - IOPS-bound (write workloads)
#     [s]  sequential read - throughput (large file scans)
#     [S]  sequential write- throughput (backups, ingest)
#
#   Each run uses libaio, queue depth 32, 4 KiB blocks, direct I/O.
#   The test file is created in the directory you pick, then deleted
#   automatically when the run finishes.
#
#   Direct I/O (`--direct=1`) bypasses the page cache so numbers reflect
#   the disk, not RAM. Don't run on a path you care about: writes are
#   destructive within the test file.
#   Default directory is /var/tmp: on Debian 13 /tmp is a tmpfs (RAM), so
#   a test there would measure memory, not the disk. A tmpfs target is
#   refused. The test file is removed even if you stop fio with Ctrl+C.
# examples:
#   fio --name=t --filename=/tmp/t --size=1G --rw=randread --bs=4k \
#       --direct=1 --ioengine=libaio --iodepth=32 --runtime=30 --time_based \
#       --group_reporting

run() {
    local kind dir size rw bs cmd
    echo "  [r] random read  [w] random write  [s] seq read  [S] seq write"
    read -r -p "  Profile [r]: " kind; kind="${kind:-r}"
    read -r -e -p "  Test directory [/var/tmp]: " dir
    dir="${dir:-/var/tmp}"; dir="${dir/#\~/$HOME}"
    if [ "$(findmnt -n -o FSTYPE --target "$dir" 2>/dev/null)" = "tmpfs" ]; then
        echo "  $dir is on tmpfs (RAM): pick a directory on the disk to test."
        return 1
    fi
    read -r -p "  Test file size [1G]: " size; size="${size:-1G}"

    case "$kind" in
        r)  rw=randread;  bs=4k  ;;
        w)  rw=randwrite; bs=4k  ;;
        s)  rw=read;      bs=1M  ;;
        S)  rw=write;     bs=1M  ;;
        *)  echo "  unknown profile"; return 1 ;;
    esac

    local file="$dir/.bash3lper-fio-test"
    # Remove the test file however fio ends (done, error or Ctrl+C).
    # shellcheck disable=SC2064  # expand now: $file is gone when EXIT fires
    trap "rm -f -- $(printf '%q' "$file")" EXIT
    cmd=$(printf 'fio --name=bash3lper --filename=%q --size=%q --rw=%s --bs=%s --direct=1 --ioengine=libaio --iodepth=32 --runtime=30 --time_based --group_reporting' \
        "$file" "$size" "$rw" "$bs")
    run_traced "$cmd"
    rm -f -- "$file"
}
