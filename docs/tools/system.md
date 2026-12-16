# System

[← Back to index](INDEX.md)

## Quick stats (live)

> Live dashboard - load/CPU/temps/RAM/disks/uptime, auto-refresh

- **Install:** `(built-in) - optional: lm-sensors, sysstat, hddtemp`
- **Requires:** `awk df free uname`
- **Tags:** system,info,stats,live,dashboard,load,uptime,temperature
- **Plugin:** `tools.d/01-system/05-stats.sh`

**Documentation**

>   Live auto-refreshing dashboard:
>     • Uptime + boot time
>     • Load 1/5/15  - colored bar (load1 / nproc)
>     • CPU usage    - bar (Δ /proc/stat between ticks, no iostat needed)
>     • CPU temp     - lm-sensors (CPU Temp/Core 0/Tdie/Tctl/Package id/temp1)
>     • Motherboard  - lm-sensors (Sys Temp/Board Temp)
>     • GPU temp     - lm-sensors (edge/junction/GPU/Tgpu)
>     • HDD temps    - hddtemp -n /dev/<sd|hd|nvme>* (per disk)
>     • Fan speed    - lm-sensors
>     • Memory       - bar (used / total) + swap when present
>     • Disk free    - / and $HOME
>     • System info  - kernel, pkg manager, last update (apt/dnf/pacman/…)
>   Press any key to exit. Refresh interval: BASH3LPER_STATS_INTERVAL (default 2s).

**Examples**

```bash
  BASH3LPER_STATS_INTERVAL=1 …    # 1-second refresh
  uptime ; cat /proc/loadavg      # raw load
  sensors                         # raw lm-sensors output
  hddtemp -n /dev/sda             # one disk's temperature
  free -h                         # memory
  df -h /                         # disk free
```

---

## OS info

> Kernel, distro release, hardware platform, CPU, virt

- **Install:** `(built-in)`
- **Requires:** `uname`
- **Tags:** system,info,kernel,cpu,distro
- **Plugin:** `tools.d/01-system/10-osinfo.sh`

**Documentation**

>   Pretty grouped report:
>     • Kernel        - uname -a / -r / -m
>     • Distribution  - /etc/os-release (or lsb_release fallback)
>     • Hardware      - CPU model, cores, arch, virtualization
>   Honors NO_COLOR=1.

**Examples**

```bash
  uname -a
  uname -r              # kernel version only
  lsb_release -a        # distro release info (Debian/Ubuntu)
  cat /etc/os-release   # systemd-style release info
  lscpu                 # full CPU details
  systemd-detect-virt   # vm/container hypervisor
```

---

## Hardware (lshw)

> Detailed hardware tree (CPU, memory, disks, NICs, USB, PCI)

- **Install:** `apt install lshw`
- **Requires:** `lshw`
- **Tags:** system,hardware,lshw,info,inventory
- **Plugin:** `tools.d/01-system/15-lshw.sh`

**Documentation**

>   Walks /sys, /proc, DMI/SMBIOS, PCI and USB to build a hardware tree.
>   This launcher offers four canned views:
>     [s] short        - compact summary (most readable)
>     [d] disk         - storage only (model, FW, capacity, partitions)
>     [n] network      - NICs, drivers, link state, MAC
>     [c] cpu+memory   - CPU model + DIMM slots and capacity
>     [a] all          - full tree (huge, paged through less)
> 
>   Run as root to surface every detail (DMI/SMBIOS quotes, serial numbers,
>   firmware revisions). As a regular user, lshw warns and hides some
>   fields.

**Examples**

```bash
  lshw -short
  lshw -class disk
  lshw -class network
  lshw -json | jq          # machine-readable, pipe-friendly
  lshw -html > hw.html     # share-friendly report
```

---

## Uptime

> Boot time, load averages, logged-in users

- **Install:** `(built-in)`
- **Requires:** `uptime`
- **Tags:** system,info,load
- **Plugin:** `tools.d/01-system/20-uptime.sh`

**Documentation**

>   Grouped report:
>     • Boot      - boot timestamp, pretty uptime
>     • Load      - 1/5/15 min averages, color-coded against #CPU
>     • Sessions  - quick session count from `who`

**Examples**

```bash
  uptime
  uptime -p             # "up 4 days, 7 hours"
  uptime -s             # boot timestamp
  cat /proc/loadavg     # raw load averages
```

---

## Hostname & DNS

> Local name, FQDN, IPs, DNS servers, default route

- **Install:** `(built-in)`
- **Requires:** `hostname`
- **Tags:** system,info,network,dns
- **Plugin:** `tools.d/01-system/30-hostname.sh`

**Documentation**

>   Grouped report:
>     • Identity   - short / FQDN / domain
>     • Addresses  - IPv4 + IPv6 per interface (ip -br)
>     • DNS        - nameservers (/etc/resolv.conf or resolvectl)
>     • Gateway    - default route + public IP (best-effort)

**Examples**

```bash
  hostname -s
  hostname -f
  hostname -I
  resolvectl status
  ip -br addr
  ip route show default
```

---

## Memory info

> Free/used/cached RAM, swap, top memory consumers

- **Install:** `apt install procps`
- **Requires:** `free`
- **Tags:** system,memory,ram,swap,info
- **Plugin:** `tools.d/01-system/40-meminfo.sh`

**Documentation**

>   Grouped report:
>     • RAM     - total/used/free/buff/cached + usage bar
>     • Swap    - total/used/free + usage bar
>     • Top 5   - heaviest processes by RSS

**Examples**

```bash
  free -h
  free -m -s 2
  vmstat 1 5
  ps aux --sort=-%mem | head
```

---

## Who is online

> Currently logged-in users (TTY, login time, source, idle, cmd)

- **Install:** `(built-in)`
- **Requires:** `who`
- **Tags:** system,users,session
- **Plugin:** `tools.d/01-system/50-who.sh`

**Documentation**

>   Combines `who -H` (TTY, login time, source IP) with `w` (idle + current
>   command) into a single colorized table.

**Examples**

```bash
  who -H                # with column headers
  who -a                # everything (including boot time)
  w                     # who + what each user is doing
  loginctl list-sessions
```

---

## Last logins

> Recent login history from /var/log/wtmp + reboots + bad attempts

- **Install:** `apt install util-linux`
- **Requires:** `last`
- **Tags:** system,users,security,audit
- **Plugin:** `tools.d/01-system/60-last.sh`

**Documentation**

>   Grouped report:
>     • Logins   - last 20 successful sessions (from /var/log/wtmp)
>     • Reboots  - last 5 boots
>     • Failed   - last 10 failed attempts (lastb, needs root)
>   Override count with BASH3LPER_LAST_N (default 20).

**Examples**

```bash
  last -F | head -30
  last reboot
  last -x
  lastb -F                # needs root
```

---

## Monitor32 -a

> Bash3lper consolidated dashboard (system+net+disk+services)

- **Install:** `(bundled)`
- **Requires:** `bash`
- **Tags:** system,info,dashboard,bundled
- **Plugin:** `tools.d/01-system/70-monitor32.sh`

**Documentation**

>   Wrapper around the bundled `scripts/bashelper_Monitor32.sh -a` which
>   prints a one-shot snapshot of system, load, CPU, memory, network,
>   ping, disks, services and temperatures.

**Examples**

```bash
  bashelper_Monitor32.sh -a       # everything
  bashelper_Monitor32.sh -s       # system only
  bashelper_Monitor32.sh -e       # services only
  bashelper_Monitor32.sh -t       # temperatures
```

---

