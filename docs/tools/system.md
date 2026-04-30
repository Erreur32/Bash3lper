# System

[← Back to index](INDEX.md)

## OS info

> Kernel, distro release, hardware platform, CPU, virt

- **Status:** ✅ available
- **Requires:** `uname`
- **Tags:** system,info,kernel,cpu,distro
- **Plugin:** `tools.d/01-system/10-osinfo.sh`

**Documentation**

>   Pretty grouped report:
>     • Kernel        — uname -a / -r / -m
>     • Distribution  — /etc/os-release (or lsb_release fallback)
>     • Hardware      — CPU model, cores, arch, virtualization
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

## Uptime

> Boot time, load averages, logged-in users

- **Status:** ✅ available
- **Requires:** `uptime`
- **Tags:** system,info,load
- **Plugin:** `tools.d/01-system/20-uptime.sh`

**Documentation**

>   Grouped report:
>     • Boot      — boot timestamp, pretty uptime
>     • Load      — 1/5/15 min averages, color-coded against #CPU
>     • Sessions  — quick session count from `who`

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

- **Status:** ✅ available
- **Requires:** `hostname`
- **Tags:** system,info,network,dns
- **Plugin:** `tools.d/01-system/30-hostname.sh`

**Documentation**

>   Grouped report:
>     • Identity   — short / FQDN / domain
>     • Addresses  — IPv4 + IPv6 per interface (ip -br)
>     • DNS        — nameservers (/etc/resolv.conf or resolvectl)
>     • Gateway    — default route + public IP (best-effort)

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

- **Status:** ✅ available
- **Requires:** `free`
- **Tags:** system,memory,ram,swap,info
- **Plugin:** `tools.d/01-system/40-meminfo.sh`

**Documentation**

>   Grouped report:
>     • RAM     — total/used/free/buff/cached + usage bar
>     • Swap    — total/used/free + usage bar
>     • Top 5   — heaviest processes by RSS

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

- **Status:** ✅ available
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

- **Status:** ✅ available
- **Requires:** `last`
- **Tags:** system,users,security,audit
- **Plugin:** `tools.d/01-system/60-last.sh`

**Documentation**

>   Grouped report:
>     • Logins   — last 20 successful sessions (from /var/log/wtmp)
>     • Reboots  — last 5 boots
>     • Failed   — last 10 failed attempts (lastb, needs root)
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

- **Status:** ✅ available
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

