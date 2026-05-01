# Network

[← Back to index](INDEX.md)

## bmon

> Per-interface bandwidth monitor with detailed stats

- **Status:** ✅ available
- **Requires:** `bmon`
- **Tags:** network,bandwidth,interface,interactive
- **Plugin:** `tools.d/03-network/05-bmon.sh`

**Documentation**

>   ncurses tool with 3 panes: interface list, traffic graph, detailed stats.
> 
>   Auto-selects the default-route interface (skips `lo`). Override:
>     BASH3LPER_BMON_IFACE=eth0   # force interface
>   Keys: ↑↓ select interface · g graph · d details · q quit

**Examples**

```bash
  bmon
  bmon -p eth0,wlan0            # specific interfaces
  bmon -r 0.5                   # half-second refresh
```

---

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

## vnstat

> Long-term traffic accounting (hourly/daily/monthly)

- **Status:** ✅ available
- **Requires:** `vnstat`
- **Tags:** network,bandwidth,history,daemon
- **Plugin:** `tools.d/03-network/50-vnstat.sh`

**Documentation**

>   Logs traffic in a SQLite-ish DB updated by `vnstatd`. Unlike live tools,
>   vnstat shows historical totals - perfect for ISP quotas.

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

## gping

> Ping with a real-time chart (multi-host comparison)

- **Status:** ✅ available
- **Requires:** `gping`
- **Tags:** network,ping,gping,visual,graph
- **Plugin:** `tools.d/03-network/75-gping.sh`

**Documentation**

>   Live ASCII graph of round-trip times. Pass several hosts to compare
>   them on the same chart (a great gateway-vs-internet sanity check).
> 
>   Common flags:
>     -n FREQ           pings per second (default 1)
>     -b N              buffer N seconds in the graph
>     -i IP[,IP…]       comma-separated list (alt syntax)
>     --cmd "CMD ARGS"  graph anything that prints a number per line
>     -4 / -6           force IPv4 / IPv6

**Examples**

```bash
  gping 1.1.1.1 8.8.8.8
  gping 1.1.1.1 -n 5 -b 60
  gping --cmd 'curl -s -o /dev/null -w %{time_total} https://example.com'
```

---

## bandwhich

> Live per-process / per-connection / per-remote bandwidth (TUI)

- **Status:** ✅ available
- **Requires:** `bandwhich`
- **Tags:** network,bandwidth,bandwhich,process,tui
- **Plugin:** `tools.d/03-network/80-bandwhich.sh`

**Documentation**

>   Splits the wire into three live tables:
>     1. Process            - totals per binary
>     2. Connection         - per-flow source/dest/port
>     3. Remote address     - totals per remote IP (rDNS resolved)
> 
>   Needs root or CAP_NET_RAW + CAP_NET_ADMIN to sniff the interface.
>   Filter the interface with `-i IFACE`; otherwise it picks the first
>   active one.
> 
>   Useful flags:
>     -i IFACE        bind to a specific interface
>     -r              raw IPs (no rDNS lookups)
>     -t              total mode (one summary at exit)
>     --no-resolve    same as -r (newer versions)

**Examples**

```bash
  sudo bandwhich
  sudo bandwhich -i eth0
  sudo bandwhich -r              # skip DNS resolution
```

---

## croc

> End-to-end encrypted file transfer between any two computers

- **Status:** ✅ available
- **Requires:** `croc`
- **Tags:** network,transfer,croc,p2p,encrypted,send
- **Plugin:** `tools.d/03-network/90-croc.sh`

**Documentation**

>   croc (https://github.com/schollz/croc) sends files between any two
>   computers behind any NAT, no port-forwarding, no account, no cloud.
>   Crypto: PAKE-derived keys, end-to-end. Resumable on flaky links.
> 
>   Workflow:
>     [s] sender   - pick a path, croc prints a CODE-PHRASE
>     [r] receive  - paste the same CODE-PHRASE on the other host
> 
>   Useful flags (when running directly):
>     --code CODE          fixed code-phrase (instead of auto-generated)
>     --no-local           skip LAN auto-discovery
>     --relay HOST:PORT    use your own relay
>     --hash blake2|imohash hash to verify integrity
>     --classical          legacy compatibility mode
> 
>   Default public relay is hosted by the author (free).

**Examples**

```bash
  croc send report.pdf
  croc 1234-blue-rocket-lemon
  croc --code mysecret send dir/
```

---

