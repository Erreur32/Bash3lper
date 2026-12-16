# Network diag

[← Back to index](INDEX.md)

## ss listening

> Listening TCP/UDP sockets with PID (modern netstat)

- **Install:** `apt install iproute2`
- **Requires:** `ss`
- **Tags:** network,sockets,ports,diag
- **Plugin:** `tools.d/04-netdiag/10-ss.sh`

**Documentation**

>   `ss` from iproute2 replaces `netstat`. Way faster and gives PID/program
>   without -p workarounds.

**Examples**

```bash
  ss -tulpn                     # listening tcp/udp + PID
  ss -tan                       # all tcp, numeric
  ss -s                         # summary (counts per family)
  ss -tp state established      # established TCP
  ss -K dst 1.2.3.4             # kill matching sockets (root)
```

---

## witr port owner

> "Who is on this port?" - PID + process name for a given TCP/UDP port

- **Install:** `curl -fsSL https://raw.githubusercontent.com/pranshuparmar/witr/main/install.sh | bash`
- **Requires:** `witr`
- **Tags:** network,ports,pid,process,diag
- **Plugin:** `tools.d/04-netdiag/12-witr.sh`

**Documentation**

>   witr ("what is the running ...") prints the PID and process name owning a
>   given port. Lighter than `ss -tulpn | grep :<port>` when you just want
>   "who's holding 8080 again?".

**Examples**

```bash
  witr 8080
  witr 22
  sudo witr 80                 # root sees PIDs of other users' sockets
```

---

## ipcalc

> IP / CIDR subnet calculator - net, broadcast, range, hosts

- **Install:** `apt install ipcalc`
- **Requires:** `ipcalc`
- **Tags:** netdiag,ip,cidr,subnet,ipcalc,calculator
- **Plugin:** `tools.d/04-netdiag/15-ipcalc.sh`

**Documentation**

>   Decomposes any IP address with prefix or netmask into:
>     • Network / Netmask / Broadcast
>     • HostMin .. HostMax (and total host count)
>     • Wildcard mask
>     • Class (A/B/C, RFC1918, etc.)
> 
>   Useful flags:
>     -n        no colors / no ANSI
>     -b        no binary representation
>     -h        skip HTML output (just text)
>     SPLIT     split a network into smaller subnets
>     DEAGG     deaggregate a CIDR range

**Examples**

```bash
  ipcalc 192.168.1.0/24
  ipcalc 10.0.0.0/8 255.255.0.0
  ipcalc 192.168.1.0/24 - 192.168.1.128
  ipcalc 192.168.0.0/16 -s 64                # split into 64-host subnets
```

---

## mtr

> Continuous traceroute + ping per hop

- **Install:** `apt install mtr-tiny`
- **Requires:** `mtr`
- **Tags:** network,latency,routing,diag
- **Plugin:** `tools.d/04-netdiag/20-mtr.sh`

**Documentation**

>   Best tool to diagnose intermittent path issues: shows loss% and latency
>   for each hop, refreshed live.

**Examples**

```bash
  mtr 8.8.8.8
  mtr -r 1.1.1.1                # report mode (10 cycles, then quit)
  mtr -T -P 443 host            # TCP probes on port 443
  mtr -n host                   # no DNS
```

---

## dig

> DNS lookup tool (BIND utilities)

- **Install:** `apt install dnsutils`
- **Requires:** `dig`
- **Tags:** network,dns,diag
- **Plugin:** `tools.d/04-netdiag/30-dig.sh`

**Documentation**

>   Powerful DNS query tool. Supports any record type, custom servers, DNSSEC.

**Examples**

```bash
  dig example.com               # default A record
  dig example.com MX            # MX records
  dig +short example.com        # value-only
  dig @8.8.8.8 example.com      # query a specific resolver
  dig +trace example.com        # follow delegations from root
  dig -x 1.2.3.4                # reverse DNS
  dig +dnssec example.com       # DNSSEC RRs
```

---

## dog

> DNS lookup with colors + JSON, friendlier than dig

- **Install:** `https://github.com/ogham/dog/releases`
- **Requires:** `dog`
- **Tags:** netdiag,dns,dog,resolve
- **Plugin:** `tools.d/04-netdiag/35-dog.sh`

**Documentation**

>   Drop-in replacement for `dig` from the eza/exa author. Coloured
>   output, sane defaults, JSON when you ask. By default queries A
>   records over UDP via /etc/resolv.conf.
> 
>   Useful flags:
>     -t TYPE              record type (A, AAAA, MX, TXT, SRV, …)
>     -n SERVER            use a specific resolver (e.g. 1.1.1.1, 8.8.8.8)
>     -T                   force TCP
>     -S                   short answer (just the data)
>     -J                   JSON output
>     -t any               every record type at once

**Examples**

```bash
  dog example.com
  dog example.com MX
  dog -n 1.1.1.1 example.com
  dog -J example.com TXT          # JSON output
```

---

## traceroute

> Trace network path to a host

- **Install:** `apt install traceroute`
- **Requires:** `traceroute`
- **Tags:** network,routing,diag
- **Plugin:** `tools.d/04-netdiag/40-traceroute.sh`

**Documentation**

>   Sends UDP/ICMP/TCP probes with increasing TTL to discover each router
>   along the path. Use -T (TCP SYN) when ICMP is filtered.

**Examples**

```bash
  traceroute example.com
  traceroute -T -p 443 host     # TCP SYN to 443 (good through firewalls)
  traceroute -I host            # ICMP (often blocked)
  traceroute -n host            # no DNS
```

---

## nmap localhost

> Quick port scan of the local machine

- **Install:** `apt install nmap`
- **Requires:** `nmap`
- **Tags:** network,ports,scan,security,diag
- **Plugin:** `tools.d/04-netdiag/50-nmap-local.sh`

**Documentation**

>   Scans local listening ports. For remote scans, prefer running nmap
>   directly with appropriate flags (and authorization).

**Examples**

```bash
  nmap localhost                # default 1k common ports
  nmap -p- localhost            # all 65535 ports
  nmap -sV -sC localhost        # version detection + default scripts
  nmap -p 22,80,443 host        # specific ports
  nmap -sn 192.168.1.0/24       # ping sweep on a subnet
```

---

## tcpdump 50 packets

> Capture and decode 50 packets on the active interface

- **Install:** `apt install tcpdump`
- **Requires:** `tcpdump`
- **Tags:** network,capture,packets,diag,security
- **Plugin:** `tools.d/04-netdiag/60-tcpdump.sh`

**Documentation**

>   Packet sniffer. Filter syntax is BPF (`man pcap-filter`).
>   This launcher captures 50 packets then exits - adjust below if needed.

**Examples**

```bash
  tcpdump -i eth0 -n -c 50
  tcpdump -i any port 443
  tcpdump -i eth0 'host 1.2.3.4 and not port 22'
  tcpdump -w out.pcap -i eth0   # write to file (open with wireshark)
  tcpdump -r out.pcap -A        # read pcap, ASCII payload
```

---

## ping

> Send 4 ICMP echo requests

- **Install:** `apt install iputils-ping`
- **Requires:** `ping`
- **Tags:** network,latency,diag
- **Plugin:** `tools.d/04-netdiag/70-ping.sh`

**Documentation**

>   Most basic reachability test. Use -c to limit, -W to set timeout per probe.

**Examples**

```bash
  ping -c 4 example.com
  ping -i 0.2 -c 50 host        # 200 ms interval
  ping -s 1500 -M do host       # MTU probe (don't fragment)
  ping -f host                  # flood (root, careful)
```

---

## curl -I (HTTP head)

> Fetch HTTP headers only

- **Install:** `apt install curl`
- **Requires:** `curl`
- **Tags:** network,http,diag
- **Plugin:** `tools.d/04-netdiag/80-curl-head.sh`

**Documentation**

>   Useful to verify TLS, redirects, server header, cache status without
>   downloading the body.

**Examples**

```bash
  curl -I https://example.com
  curl -IL https://example.com           # follow redirects
  curl -I -H "User-Agent: x" https://...
  curl -I --resolve host:443:1.2.3.4 https://host
```

---

## xh

> curl/HTTPie replacement: colors, JSON, compact, fast

- **Install:** `cargo install xh  ||  https://github.com/ducaale/xh/releases`
- **Requires:** `xh`
- **Tags:** netdiag,http,curl,httpie,xh,api
- **Plugin:** `tools.d/04-netdiag/85-xh.sh`

**Documentation**

>   HTTPie-compatible syntax in a Rust binary. Defaults that matter:
>     • follows redirects automatically? NO - opt in with -F
>     • prints headers + body, prettified for JSON / HTML
>     • uses HTTPS when scheme is missing
> 
>   Common flags:
>     -F, --follow            follow redirects
>     -h, --headers           print response headers only
>     -b, --body              print response body only
>     -d, --download          stream to a file
>     -A bearer -a TOKEN      bearer auth
>     --pretty=FMT            none | colors | format | all
>     -j, --json              force JSON content-type on POST
> 
>   HTTPie-style request items (no quoting required):
>     KEY=VALUE       JSON body field
>     KEY:=VALUE      JSON body field (raw, no quoting → numbers/bool)
>     KEY==VALUE      query string
>     KEY:VALUE       header

**Examples**

```bash
  xh https://httpbin.org/get
  xh POST httpbin.org/post hello=world admin:=true
  xh -F https://google.com           # follow redirects
  xh -h https://example.com          # headers only
```

---

