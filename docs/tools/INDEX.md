# Bash3lper — Tool catalog

_Generated automatically from `tools.d/` on 2026-04-29._

| Category | Tools |
|----------|-------|
| [System](system.md) | 7 |
| [Monitoring](monitoring.md) | 7 |
| [Network](network.md) | 8 |
| [Network diag](netdiag.md) | 8 |
| [Disk](disk.md) | 5 |
| [Logs](logs.md) | 7 |
| [Security](security.md) | 6 |
| [Packages](packages.md) | 5 |
| [Cron](cron.md) | 1 |
| [File managers](files.md) | 6 |
| [Misc](misc.md) | 6 |

## Quick search

- **[OS info](system.md#os-info)** — Kernel, distro release, hardware platform  _<sub>system,info,kernel</sub>_
- **[Uptime](system.md#uptime)** — Boot time, load averages, logged-in users  _<sub>system,info,load</sub>_
- **[Hostname & DNS](system.md#hostname--dns)** — Local name, FQDN, IPs, DNS servers  _<sub>system,info,network,dns</sub>_
- **[Memory info](system.md#memory-info)** — Free/used/cached RAM, swap, top memory consumers  _<sub>system,memory,ram,swap,info</sub>_
- **[Who is online](system.md#who-is-online)** — Currently logged-in users (TTY, login time, source)  _<sub>system,users,session</sub>_
- **[Last logins](system.md#last-logins)** — Recent login history from /var/log/wtmp  _<sub>system,users,security,audit</sub>_
- **[Monitor32 -a](system.md#monitor32--a)** — Bash3lper consolidated dashboard (system+net+disk+services)  _<sub>system,info,dashboard,bundled</sub>_
- **[htop](monitoring.md#htop)** — Interactive process viewer (de-facto top replacement)  _<sub>cpu,memory,interactive,classic</sub>_
- **[btop](monitoring.md#btop)** — Modern resource monitor (CPU/RAM/disk/net/proc) — C++ successor of bpytop  _<sub>cpu,memory,disk,network,interactive</sub>_
- **[bpytop](monitoring.md#bpytop)** — Python predecessor of btop (same UI, lighter dependency)  _<sub>cpu,memory,disk,network,interactive,python</sub>_
- **[Glances](monitoring.md#glances)** — Cross-platform Python monitor (CPU/mem/disk/net/sensors/docker)  _<sub>cpu,memory,network,disk,sensors,interactive,web</sub>_
- **[gtop](monitoring.md#gtop)** — Graphical (charts) terminal monitor (Node.js)  _<sub>cpu,memory,disk,network,interactive,nodejs</sub>_
- **[vtop](monitoring.md#vtop)** — Activity Monitor for the terminal (Node.js)  _<sub>cpu,memory,interactive,nodejs</sub>_
- **[s-tui](monitoring.md#s-tui)** — Stress-Terminal UI — CPU temperature, frequency and power graphs  _<sub>cpu,temperature,power,interactive,benchmark</sub>_
- **[nload](network.md#nload)** — Real-time bandwidth graph per interface  _<sub>network,bandwidth,interactive</sub>_
- **[iftop](network.md#iftop)** — Bandwidth usage per host pair, like top for traffic  _<sub>network,bandwidth,host,interactive</sub>_
- **[nethogs](network.md#nethogs)** — Bandwidth grouped by *process* (not host)  _<sub>network,bandwidth,process,interactive</sub>_
- **[bmon](network.md#bmon)** — Per-interface bandwidth monitor with detailed stats  _<sub>network,bandwidth,interface,interactive</sub>_
- **[vnstat](network.md#vnstat)** — Long-term traffic accounting (hourly/daily/monthly)  _<sub>network,bandwidth,history,daemon</sub>_
- **[speedometer](network.md#speedometer)** — Animated progress bars for tx/rx  _<sub>network,bandwidth,interactive</sub>_
- **[netwatch](network.md#netwatch)** — Real-time per-host throughput (from netdiag)  _<sub>network,bandwidth,host</sub>_
- **[ttyload](network.md#ttyload)** — Color graph of system load averages over time  _<sub>load,history,interactive</sub>_
- **[ss listening](netdiag.md#ss-listening)** — Listening TCP/UDP sockets with PID (modern netstat)  _<sub>network,sockets,ports,diag</sub>_
- **[mtr](netdiag.md#mtr)** — Continuous traceroute + ping per hop  _<sub>network,latency,routing,diag</sub>_
- **[dig](netdiag.md#dig)** — DNS lookup tool (BIND utilities)  _<sub>network,dns,diag</sub>_
- **[traceroute](netdiag.md#traceroute)** — Trace network path to a host  _<sub>network,routing,diag</sub>_
- **[nmap localhost](netdiag.md#nmap-localhost)** — Quick port scan of the local machine  _<sub>network,ports,scan,security,diag</sub>_
- **[tcpdump 50 packets](netdiag.md#tcpdump-50-packets)** — Capture and decode 50 packets on the active interface  _<sub>network,capture,packets,diag,security</sub>_
- **[ping](netdiag.md#ping)** — Send 4 ICMP echo requests  _<sub>network,latency,diag</sub>_
- **[curl -I (HTTP head)](netdiag.md#curl--i-http-head)** — Fetch HTTP headers only  _<sub>network,http,diag</sub>_
- **[ncdu](disk.md#ncdu)** — Interactive disk usage analyzer (ncurses du)  _<sub>disk,usage,interactive,navigate</sub>_
- **[duf](disk.md#duf)** — Pretty `df` replacement, colored, grouped  _<sub>disk,filesystems,info</sub>_
- **[df -hT](disk.md#df--ht)** — Mounted filesystems with type and free space  _<sub>disk,filesystems,info</sub>_
- **[Big files in /var/log](disk.md#big-files-in-varlog)** — Top 10 largest files under /var/log  _<sub>disk,logs,find</sub>_
- **[lsof open files](disk.md#lsof-open-files)** — List open files (and sockets) — paged  _<sub>disk,files,sockets,process,diag</sub>_
- **[journalctl -xe](logs.md#journalctl--xe)** — Recent system logs with explanations  _<sub>logs,systemd,journal</sub>_
- **[journalctl -f](logs.md#journalctl--f)** — Follow systemd journal live (Ctrl-C to stop)  _<sub>logs,systemd,journal,live</sub>_
- **[journalctl errors](logs.md#journalctl-errors)** — Errors and worse since boot  _<sub>logs,systemd,journal,errors</sub>_
- **[dmesg -T](logs.md#dmesg--t)** — Kernel ring buffer with human timestamps  _<sub>logs,kernel,boot</sub>_
- **[multitail](logs.md#multitail)** — Tail multiple files in split panes with coloring  _<sub>logs,interactive,multi</sub>_
- **[lnav](logs.md#lnav)** — Log navigator with syntax-aware queries (SQL on logs)  _<sub>logs,interactive,sql,timeline</sub>_
- **[tail -f syslog](logs.md#tail--f-syslog)** — Plain `tail -f /var/log/syslog`  _<sub>logs,live,classic</sub>_
- **[fail2ban status](security.md#fail2ban-status)** — List active jails and banned IPs  _<sub>security,bans,ssh,intrusion</sub>_
- **[ufw status](security.md#ufw-status)** — Uncomplicated firewall status (verbose)  _<sub>security,firewall,iptables</sub>_
- **[Failed services](security.md#failed-services)** — systemd units in failed state  _<sub>systemd,services,health</sub>_
- **[Last logins](security.md#last-logins)** — last -F (recent successful logins)  _<sub>security,users,audit</sub>_
- **[Failed logins](security.md#failed-logins)** — lastb -F (failed login attempts, root only)  _<sub>security,users,audit,intrusion</sub>_
- **[w](security.md#w)** — Active sessions and what each user is running  _<sub>users,sessions,activity</sub>_
- **[apt update](packages.md#apt-update)** — Refresh package lists and show upgradable packages  _<sub>packages,apt,update,debian</sub>_
- **[apt upgrade](packages.md#apt-upgrade)** — Upgrade all packages, prune leftovers  _<sub>packages,apt,upgrade,debian</sub>_
- **[Install essentials](packages.md#install-essentials)** — Curated install groups (monitoring, network, build, utils, security)  _<sub>packages,apt,install,curated</sub>_
- **[dpkg list](packages.md#dpkg-list)** — All installed packages (paged)  _<sub>packages,dpkg,debian,inventory</sub>_
- **[updatedb](packages.md#updatedb)** — Refresh the locate database  _<sub>packages,locate,index</sub>_
- **[All user crontabs](cron.md#all-user-crontabs)** — Crontab of every login user (UID >= 1000)  _<sub>cron,scheduling,audit</sub>_
- **[Midnight Commander](files.md#midnight-commander)** — Two-pane orthodox file manager with built-in editor and shell  _<sub>files,manager,interactive,classic,ftp,sftp</sub>_
- **[nnn](files.md#nnn)** — Tiny, blazing-fast vim-keys file manager  _<sub>files,manager,interactive,minimal,vim</sub>_
- **[ranger](files.md#ranger)** — Three-pane vim-keys file manager with previews (Python)  _<sub>files,manager,interactive,vim,preview,python</sub>_
- **[lf](files.md#lf)** — Ranger-like file manager in Go (single binary, fast)  _<sub>files,manager,interactive,vim,preview,go</sub>_
- **[yazi](files.md#yazi)** — Modern Rust file manager with image preview & async I/O  _<sub>files,manager,interactive,vim,preview,rust,async</sub>_
- **[broot](files.md#broot)** — Tree-based fuzzy navigator with preview (Rust)  _<sub>files,manager,fuzzy,tree,rust,interactive</sub>_
- **[tty-clock](misc.md#tty-clock)** — Big ASCII clock  _<sub>fun,clock</sub>_
- **[Fix Bash3lper perm.](misc.md#fix-bash3lper-perm)** — Reset ownership and rwX perms of the project tree  _<sub>permissions,maintenance</sub>_
- **[Add to .bashrc](misc.md#add-to-bashrc)** — Add bash3lper alias and PATH entry to ~/.bashrc  _<sub>install,shell,bashrc</sub>_
- **[Remove from .bashrc](misc.md#remove-from-bashrc)** — Strip bash3lper-related lines from ~/.bashrc (with backup)  _<sub>install,shell,bashrc,uninstall</sub>_
- **[figlet](misc.md#figlet)** — ASCII-art text rendering with 460+ fonts (and optional lolcat)  _<sub>fun,ascii,banner,text,figlet,lolcat</sub>_
- **[lolcat](misc.md#lolcat)** — Rainbow-color any input. Pipe stdin through it for instant joy.  _<sub>fun,color,rainbow,pipe</sub>_
