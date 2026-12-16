# Benchmark

[← Back to index](INDEX.md)

## hyperfine

> Statistical benchmark of one or many commands

- **Status:** ❌ not installed (`apt install hyperfine`)
- **Requires:** `hyperfine`
- **Tags:** benchmark,perf,hyperfine,timing
- **Plugin:** `tools.d/17-benchmark/10-hyperfine.sh`

**Documentation**

>   Runs each command N times (with warm-up), reports min/mean/max and
>   relative speedup when comparing several. Detects outliers automatically.
> 
>   Useful flags:
>     -w, --warmup N         run N warm-up rounds (cache, JIT, …)
>     -m, --min-runs N       minimum number of timed runs (default 10)
>     -p, --prepare CMD      run CMD before each timed iteration
>     --cleanup CMD          run CMD after each iteration
>     -i, --ignore-failure   keep going even if a command exits non-zero
>     -L, --parameter-list NAME VAL[,VAL…]   sweep over a parameter
>     --export-json FILE     save raw timings (great for CI dashboards)

**Examples**

```bash
  hyperfine 'sleep 0.3'
  hyperfine 'grep foo big.log' 'rg foo big.log'
  hyperfine -L size 1G,5G,10G 'dd if=/dev/zero of=/tmp/x bs=1M count={size}'
  hyperfine --export-json results.json 'make' 'ninja'
```

---

## stress-ng

> CPU/IO/VM/disk stress test (great with monitoring side-by-side)

- **Status:** ❌ not installed (`apt install stress-ng`)
- **Requires:** `stress-ng`
- **Tags:** benchmark,stress,cpu,io,memory,load
- **Plugin:** `tools.d/17-benchmark/20-stress-ng.sh`

**Documentation**

>   Successor of the classic `stress`, with hundreds of stressors and a
>   metrics summary at the end. Useful to:
>     • check thermals/throttling under sustained load
>     • verify system stability after kernel/driver upgrades
>     • generate predictable load while profiling another tool
> 
>   Common stressors:
>     --cpu N             N CPU-bound workers
>     --vm  N             N memory-allocator workers
>     --io  N             N synchronous disk I/O workers
>     --hdd N             N file-write workers
>     --matrix N          dense matrix maths
>     --timeout DUR       stop after DUR (e.g. 30s, 5m)
>     --metrics-brief     condensed report at exit
> 
>   Always set --timeout. Without it, stress-ng runs until killed.

**Examples**

```bash
  stress-ng --cpu 4 --timeout 30s --metrics-brief
  stress-ng --vm 2 --vm-bytes 1G --timeout 1m
  stress-ng --hdd 2 --hdd-bytes 2G --timeout 1m
  stress-ng --cpu 0 --timeout 1m       # 0 = autodetect cores
```

---

## fio

> Sequential and random read/write throughput + IOPS

- **Status:** ❌ not installed (`apt install fio`)
- **Requires:** `fio`
- **Tags:** benchmark,disk,io,iops,fio
- **Plugin:** `tools.d/17-benchmark/30-fio.sh`

**Documentation**

>   The reference disk benchmarker. This launcher offers four canned
>   profiles run against a 1 GiB temp file:
>     [r]  random read     - IOPS-bound (DBs, browsing)
>     [w]  random write    - IOPS-bound (write workloads)
>     [s]  sequential read - throughput (large file scans)
>     [S]  sequential write- throughput (backups, ingest)
> 
>   Each run uses libaio, queue depth 32, 4 KiB blocks, direct I/O.
>   The test file is created in the directory you pick, then deleted
>   automatically when the run finishes.
> 
>   Direct I/O (`--direct=1`) bypasses the page cache so numbers reflect
>   the disk, not RAM. Don't run on a path you care about: writes are
>   destructive within the test file.
>   Default directory is /var/tmp: on Debian 13 /tmp is a tmpfs (RAM), so
>   a test there would measure memory, not the disk. A tmpfs target is
>   refused. The test file is removed even if you stop fio with Ctrl+C.

**Examples**

```bash
  fio --name=t --filename=/tmp/t --size=1G --rw=randread --bs=4k \
      --direct=1 --ioengine=libaio --iodepth=32 --runtime=30 --time_based \
      --group_reporting
```

---

## iperf3

> Throughput TCP/UDP between two hosts (server + client)

- **Status:** ❌ not installed (`apt install iperf3`)
- **Requires:** `iperf3`
- **Tags:** benchmark,network,iperf,throughput
- **Plugin:** `tools.d/17-benchmark/40-iperf3.sh`

**Documentation**

>   Two roles:
>     [s] server - `iperf3 -s` (default port 5201). Runs until you Ctrl-C.
>     [c] client - `iperf3 -c HOST` connects and reports throughput.
> 
>   On the client side this launcher offers a few flags:
>     -t SECS         test duration (default 10)
>     -P N            N parallel streams
>     -R              reverse: server sends, client receives
>     -u --bandwidth  switch to UDP at a given bitrate
> 
>   For a quick LAN sanity check: server on host A, client on host B,
>   pick a 30s test. Anything below ~940 Mbit/s on a gigabit link points
>   to a cabling or NIC offload issue.

**Examples**

```bash
  iperf3 -s
  iperf3 -c 10.0.0.1 -t 30 -P 4
  iperf3 -c 10.0.0.1 -R                 # reverse direction
  iperf3 -c 10.0.0.1 -u -b 100M         # UDP @ 100 Mbit/s
```

---

