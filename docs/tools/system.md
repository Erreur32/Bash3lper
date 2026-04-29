# System

[← Back to index](INDEX.md)

## OS info

> Kernel, distro release, hardware platform

- **Status:** ✅ available
- **Requires:** `uname`
- **Tags:** system,info,kernel
- **Plugin:** `tools.d/01-system/10-osinfo.sh`

**Documentation**

>   Show OS, kernel, distribution release info. Combines `uname -a` and
>   `lsb_release -a` (or /etc/os-release fallback).

**Examples**

```bash
  uname -a
  uname -r              # kernel version only
  lsb_release -a        # distro release info (Debian/Ubuntu)
  cat /etc/os-release   # systemd-style release info
```

---

## Uptime

> Boot time, load averages, logged-in users

- **Status:** ✅ available
- **Requires:** `uptime`
- **Tags:** system,info,load
- **Plugin:** `tools.d/01-system/20-uptime.sh`

**Documentation**

>   `uptime` shows current time, system uptime, number of users and the
>   1/5/15 min load averages. Run `uptime -p` for a humanized form.

**Examples**

```bash
  uptime
  uptime -p             # "up 4 days, 7 hours"
  uptime -s             # boot timestamp
  cat /proc/loadavg     # raw load averages
```

---

## Hostname & DNS

> Local name, FQDN, IPs, DNS servers

- **Status:** ✅ available
- **Requires:** `hostname`
- **Tags:** system,info,network,dns
- **Plugin:** `tools.d/01-system/30-hostname.sh`

**Documentation**

>   Shows short and fully qualified hostname, all bound IPv4 addresses, and
>   nameservers from /etc/resolv.conf.

**Examples**

```bash
  hostname -s           # short name
  hostname -f           # FQDN
  hostname -I           # all IPs (preferred over -i which can return 127.0.1.1)
  resolvectl status     # systemd-resolved status
```

---

## Memory info

> Free/used/cached RAM, swap, top memory consumers

- **Status:** ✅ available
- **Requires:** `free`
- **Tags:** system,memory,ram,swap,info
- **Plugin:** `tools.d/01-system/40-meminfo.sh`

**Documentation**

>   Shows free/used/buff/cached RAM and swap, plus the 5 heaviest processes
>   sorted by RSS via `ps`.

**Examples**

```bash
  free -h               # human-readable
  free -m -s 2          # refresh every 2 s in MiB
  vmstat 1 5            # 5 samples of vm stats, 1 s apart
  ps aux --sort=-%mem | head
```

---

## Who is online

> Currently logged-in users (TTY, login time, source)

- **Status:** ✅ available
- **Requires:** `who`
- **Tags:** system,users,session
- **Plugin:** `tools.d/01-system/50-who.sh`

**Documentation**

>   `who` lists active sessions; add -H for headers, -a for everything,
>   -b for last boot, -r for runlevel.

**Examples**

```bash
  who -H                # with column headers
  who -a                # everything (including boot time)
  w                     # who + what each user is doing
```

---

## Last logins

> Recent login history from /var/log/wtmp

- **Status:** ✅ available
- **Requires:** `last`
- **Tags:** system,users,security,audit
- **Plugin:** `tools.d/01-system/60-last.sh`

**Documentation**

>   Reads /var/log/wtmp and prints recent successful logins. Use -F to print
>   full timestamps and -n N to limit count.

**Examples**

```bash
  last -F | head -30
  last reboot           # only system reboots
  last -x               # include shutdown/runlevel events
  lastb -F              # FAILED login attempts (need root)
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

