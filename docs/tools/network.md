# Network

[← Back to index](INDEX.md)

## nload

> Real-time bandwidth graph per interface

- **Status:** ✅ available
- **Requires:** `nload`
- **Tags:** network,bandwidth,interactive
- **Plugin:** `tools.d/03-network/10-nload.sh`

**Documentation**

>   Two stacked graphs (incoming/outgoing) with current/avg/min/max/total.
>   Switch interface with arrow keys.

**Examples**

```bash
  nload                         # all interfaces
  nload eth0                    # specific iface
  nload -m                      # multi-interface tiled view
  nload -u M -U G               # units: M=MBit, G=GByte
```

---

## iftop

> Bandwidth usage per host pair, like top for traffic

- **Status:** ✅ available
- **Requires:** `iftop`
- **Tags:** network,bandwidth,host,interactive
- **Plugin:** `tools.d/03-network/20-iftop.sh`

**Documentation**

>   Sorted live list of hostpair-bandwidth (src↔dst). Press h for help.
> 
>   Keys (in TUI):
>     n  toggle DNS resolution      p  toggle port display
>     s  toggle source              d  toggle destination
>     1/2/3  sort by 2/10/40 s avg

**Examples**

```bash
  iftop -i eth0
  iftop -P                      # show ports
  iftop -nNB                    # no DNS, no ports, bytes-per-sec
  iftop -i eth0 -f 'port 443'   # BPF filter
```

---

## nethogs

> Bandwidth grouped by *process* (not host)

- **Status:** ✅ available
- **Requires:** `nethogs`
- **Tags:** network,bandwidth,process,interactive
- **Plugin:** `tools.d/03-network/30-nethogs.sh`

**Documentation**

>   Unique in showing which PID/program is generating the traffic. Useful to
>   answer "who is hammering my uplink?".
> 
>   Keys: m cycle units · s sort by sent · r sort by recv · q quit

**Examples**

```bash
  nethogs                       # default iface
  nethogs eth0
  nethogs -p eth0               # promiscuous
  nethogs -d 5                  # refresh every 5 s
```

---

## bmon

> Per-interface bandwidth monitor with detailed stats

- **Status:** ✅ available
- **Requires:** `bmon`
- **Tags:** network,bandwidth,interface,interactive
- **Plugin:** `tools.d/03-network/40-bmon.sh`

**Documentation**

>   ncurses tool with 3 panes: interface list, traffic graph, detailed stats.
> 
>   Keys: ↑↓ select interface · g graph · d details · q quit

**Examples**

```bash
  bmon
  bmon -p eth0,wlan0            # specific interfaces
  bmon -r 0.5                   # half-second refresh
```

---

## vnstat

> Long-term traffic accounting (hourly/daily/monthly)

- **Status:** ✅ available
- **Requires:** `vnstat`
- **Tags:** network,bandwidth,history,daemon
- **Plugin:** `tools.d/03-network/50-vnstat.sh`

**Documentation**

>   Logs traffic in a SQLite-ish DB updated by `vnstatd`. Unlike live tools,
>   vnstat shows historical totals — perfect for ISP quotas.

**Examples**

```bash
  vnstat -s                     # summary (today, yesterday, this month)
  vnstat -h                     # last 24 h (hourly)
  vnstat -d                     # daily
  vnstat -m                     # monthly
  vnstat -t                     # top days
  vnstat -l                     # live mode (current rate)
```

---

## speedometer

> Animated progress bars for tx/rx

- **Status:** ❌ not installed (`apt install speedometer`)
- **Requires:** `speedometer`
- **Tags:** network,bandwidth,interactive
- **Plugin:** `tools.d/03-network/60-speedometer.sh`

**Documentation**

>   Visual bar-style throughput; can also monitor file growth.

**Examples**

```bash
  speedometer -r eth0 -t eth0   # rx and tx on the same iface
  speedometer -f /var/log/big   # watch file size
```

---

## netwatch

> Real-time per-host throughput (from netdiag)

- **Status:** ❌ not installed (`apt install netdiag`)
- **Requires:** `netwatch`
- **Tags:** network,bandwidth,host
- **Plugin:** `tools.d/03-network/70-netwatch.sh`

**Documentation**

>   Lists active connections with their current rate. Older but light.

**Examples**

```bash
  netwatch -e eth0
  netwatch -nt                  # no DNS, totals view
```

---

## ttyload

> Color graph of system load averages over time

- **Status:** ✅ available
- **Requires:** `ttyload`
- **Tags:** load,history,interactive
- **Plugin:** `tools.d/03-network/80-ttyload.sh`

**Documentation**

>   Plots 1/5/15 min load averages as a moving graph. Press q to quit.

**Examples**

```bash
  ttyload
  ttyload -m                    # monochrome
```

---

