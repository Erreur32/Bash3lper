# Bash3lper - Tool catalog

_Generated automatically from `tools.d/` on 2026-12-16._

| Category | Tools |
|----------|-------|
| [System](system.md) | 9 |
| [Monitoring](monitoring.md) | 13 |
| [Network](network.md) | 9 |
| [Network diag](netdiag.md) | 12 |
| [Disk](disk.md) | 6 |
| [Logs](logs.md) | 7 |
| [Security](security.md) | 6 |
| [Packages](packages.md) | 9 |
| [Cron](cron.md) | 3 |
| [File managers](files.md) | 8 |
| [Hardening (CVE mitigations)](hardening.md) | 7 |
| [Backup & sync](backup.md) | 5 |
| [Audit & scan](audit.md) | 5 |
| [systemd](systemd.md) | 5 |
| [Text & Files](textfiles.md) | 8 |
| [Help](help.md) | 4 |
| [Benchmark](benchmark.md) | 4 |
| [AI (LLM)](ai.md) | 1 |
| [Bash3lper setup](setup.md) | 5 |
| [Misc](misc.md) | 9 |

## Quick search

- **[Quick stats (live)](system.md#quick-stats-live)** - Live dashboard - load/CPU/temps/RAM/disks/uptime, auto-refresh  _<sub>system,info,stats,live,dashboard,load,uptime,temperature</sub>_
- **[OS info](system.md#os-info)** - Kernel, distro release, hardware platform, CPU, virt  _<sub>system,info,kernel,cpu,distro</sub>_
- **[Hardware (lshw)](system.md#hardware-lshw)** - Detailed hardware tree (CPU, memory, disks, NICs, USB, PCI)  _<sub>system,hardware,lshw,info,inventory</sub>_
- **[Uptime](system.md#uptime)** - Boot time, load averages, logged-in users  _<sub>system,info,load</sub>_
- **[Hostname & DNS](system.md#hostname--dns)** - Local name, FQDN, IPs, DNS servers, default route  _<sub>system,info,network,dns</sub>_
- **[Memory info](system.md#memory-info)** - Free/used/cached RAM, swap, top memory consumers  _<sub>system,memory,ram,swap,info</sub>_
- **[Who is online](system.md#who-is-online)** - Currently logged-in users (TTY, login time, source, idle, cmd)  _<sub>system,users,session</sub>_
- **[Last logins](system.md#last-logins)** - Recent login history from /var/log/wtmp + reboots + bad attempts  _<sub>system,users,security,audit</sub>_
- **[Monitor32 -a](system.md#monitor32--a)** - Bash3lper consolidated dashboard (system+net+disk+services)  _<sub>system,info,dashboard,bundled</sub>_
- **[htop](monitoring.md#htop)** - Interactive process viewer (de-facto top replacement)  _<sub>cpu,memory,interactive,classic</sub>_
- **[procs](monitoring.md#procs)** - ps with columns aligned, colors, and per-PID extras  _<sub>monitoring,ps,procs,processes</sub>_
- **[btop](monitoring.md#btop)** - Modern resource monitor (CPU/RAM/disk/net/proc) - C++ successor of bpytop  _<sub>cpu,memory,disk,network,interactive</sub>_
- **[bottom (btm)](monitoring.md#bottom-btm)** - Modern top with widgets - CPU, RAM, net, disks, GPU, process tree  _<sub>monitoring,top,bottom,btm,tui,dashboard</sub>_
- **[lazydocker](monitoring.md#lazydocker)** - TUI for Docker - containers, images, volumes, logs, stats  _<sub>monitoring,docker,containers,tui,lazydocker</sub>_
- **[bpytop](monitoring.md#bpytop)** - Python predecessor of btop (same UI, lighter dependency)  _<sub>cpu,memory,disk,network,interactive,python</sub>_
- **[Glances](monitoring.md#glances)** - Cross-platform Python monitor (CPU/mem/disk/net/sensors/docker)  _<sub>cpu,memory,network,disk,sensors,interactive,web</sub>_
- **[gtop](monitoring.md#gtop)** - Graphical (charts) terminal monitor (Node.js)  _<sub>cpu,memory,disk,network,interactive,nodejs</sub>_
- **[vtop](monitoring.md#vtop)** - Activity Monitor for the terminal (Node.js)  _<sub>cpu,memory,interactive,nodejs</sub>_
- **[s-tui](monitoring.md#s-tui)** - Stress-Terminal UI - CPU temperature, frequency and power graphs  _<sub>cpu,temperature,power,interactive,benchmark</sub>_
- **[ttyload](monitoring.md#ttyload)** - Color graph of system load averages over time  _<sub>load,history,interactive</sub>_
- **[viddy](monitoring.md#viddy)** - Modern `watch` - live diff highlighting, time-machine playback  _<sub>monitoring,watch,viddy,live,diff,time-machine</sub>_
- **[watch](monitoring.md#watch)** - Run a command periodically, refresh the screen each tick (procps)  _<sub>monitoring,watch,refresh,periodic</sub>_
- **[bmon](network.md#bmon)** - Per-interface bandwidth monitor with detailed stats  _<sub>network,bandwidth,interface,interactive</sub>_
- **[nload](network.md#nload)** - Real-time bandwidth graph per interface  _<sub>network,bandwidth,interactive</sub>_
- **[iftop](network.md#iftop)** - Bandwidth usage per host pair, like top for traffic  _<sub>network,bandwidth,host,interactive</sub>_
- **[nethogs](network.md#nethogs)** - Bandwidth grouped by *process* (not host)  _<sub>network,bandwidth,process,interactive</sub>_
- **[vnstat](network.md#vnstat)** - Long-term traffic accounting (hourly/daily/monthly)  _<sub>network,bandwidth,history,daemon</sub>_
- **[speedometer](network.md#speedometer)** - Animated progress bars for tx/rx  _<sub>network,bandwidth,interactive</sub>_
- **[gping](network.md#gping)** - Ping with a real-time chart (multi-host comparison)  _<sub>network,ping,gping,visual,graph</sub>_
- **[bandwhich](network.md#bandwhich)** - Live per-process / per-connection / per-remote bandwidth (TUI)  _<sub>network,bandwidth,bandwhich,process,tui</sub>_
- **[croc](network.md#croc)** - End-to-end encrypted file transfer between any two computers  _<sub>network,transfer,croc,p2p,encrypted,send</sub>_
- **[ss listening](netdiag.md#ss-listening)** - Listening TCP/UDP sockets with PID (modern netstat)  _<sub>network,sockets,ports,diag</sub>_
- **[witr port owner](netdiag.md#witr-port-owner)** - "Who is on this port?" - PID + process name for a given TCP/UDP port  _<sub>network,ports,pid,process,diag</sub>_
- **[ipcalc](netdiag.md#ipcalc)** - IP / CIDR subnet calculator - net, broadcast, range, hosts  _<sub>netdiag,ip,cidr,subnet,ipcalc,calculator</sub>_
- **[mtr](netdiag.md#mtr)** - Continuous traceroute + ping per hop  _<sub>network,latency,routing,diag</sub>_
- **[dig](netdiag.md#dig)** - DNS lookup tool (BIND utilities)  _<sub>network,dns,diag</sub>_
- **[dog](netdiag.md#dog)** - DNS lookup with colors + JSON, friendlier than dig  _<sub>netdiag,dns,dog,resolve</sub>_
- **[traceroute](netdiag.md#traceroute)** - Trace network path to a host  _<sub>network,routing,diag</sub>_
- **[nmap localhost](netdiag.md#nmap-localhost)** - Quick port scan of the local machine  _<sub>network,ports,scan,security,diag</sub>_
- **[tcpdump 50 packets](netdiag.md#tcpdump-50-packets)** - Capture and decode 50 packets on the active interface  _<sub>network,capture,packets,diag,security</sub>_
- **[ping](netdiag.md#ping)** - Send 4 ICMP echo requests  _<sub>network,latency,diag</sub>_
- **[curl -I (HTTP head)](netdiag.md#curl--i-http-head)** - Fetch HTTP headers only  _<sub>network,http,diag</sub>_
- **[xh](netdiag.md#xh)** - curl/HTTPie replacement: colors, JSON, compact, fast  _<sub>netdiag,http,curl,httpie,xh,api</sub>_
- **[ncdu](disk.md#ncdu)** - Interactive disk usage analyzer (ncurses du)  _<sub>disk,usage,interactive,navigate</sub>_
- **[duf](disk.md#duf)** - Pretty `df` replacement, colored, grouped  _<sub>disk,filesystems,info</sub>_
- **[df -hT](disk.md#df--ht)** - Mounted filesystems with type and free space  _<sub>disk,filesystems,info</sub>_
- **[Big files in /var/log](disk.md#big-files-in-varlog)** - Top 10 largest files under /var/log - sized & colored  _<sub>disk,logs,find</sub>_
- **[lsof open files](disk.md#lsof-open-files)** - List open files (and sockets) - human SIZE, colored, paged  _<sub>disk,files,sockets,process,diag</sub>_
- **[progress](disk.md#progress)** - Coreutils progress watcher - cp / mv / dd / tar / gzip etc.  _<sub>disk,progress,cp,mv,dd,tar,monitor</sub>_
- **[lnav](logs.md#lnav)** - Log navigator with syntax-aware queries (SQL on logs)  _<sub>logs,interactive,sql,timeline</sub>_
- **[journalctl -xe](logs.md#journalctl--xe)** - Recent system logs with explanations  _<sub>logs,systemd,journal</sub>_
- **[journalctl -f](logs.md#journalctl--f)** - Follow systemd journal live (Ctrl-C to stop)  _<sub>logs,systemd,journal,live</sub>_
- **[journalctl errors](logs.md#journalctl-errors)** - Errors and worse since boot  _<sub>logs,systemd,journal,errors</sub>_
- **[dmesg -T](logs.md#dmesg--t)** - Kernel ring buffer with human timestamps  _<sub>logs,kernel,boot</sub>_
- **[multitail](logs.md#multitail)** - Tail multiple files in split panes with coloring  _<sub>logs,interactive,multi</sub>_
- **[tail -f syslog](logs.md#tail--f-syslog)** - Plain `tail -f /var/log/syslog`  _<sub>logs,live,classic</sub>_
- **[fail2ban status](security.md#fail2ban-status)** - Active jails and banned IPs - grouped & colored  _<sub>security,bans,ssh,intrusion</sub>_
- **[ufw status](security.md#ufw-status)** - Uncomplicated firewall status (verbose)  _<sub>security,firewall,iptables</sub>_
- **[Last logins](security.md#last-logins)** - last -F (recent successful logins) - colored  _<sub>security,users,audit</sub>_
- **[Failed logins](security.md#failed-logins)** - lastb -F (failed login attempts, root only) - colored  _<sub>security,users,audit,intrusion</sub>_
- **[w](security.md#w)** - Active sessions and what each user is running - colored  _<sub>users,sessions,activity</sub>_
- **[Grant sudo (Bash3lper)](security.md#grant-sudo-bash3lper)** - Allow a non-root user to run bash3lper via sudo (add/del/list)  _<sub>security,sudo,users,permissions,access</sub>_
- **[apt update](packages.md#apt-update)** - Refresh package lists and show upgradable packages  _<sub>packages,apt,update,debian</sub>_
- **[apt upgrade](packages.md#apt-upgrade)** - Upgrade all packages, prune leftovers  _<sub>packages,apt,upgrade,debian</sub>_
- **[Install essentials](packages.md#install-essentials)** - Curated install groups (monitoring, network, build, utils, security)  _<sub>packages,apt,install,curated</sub>_
- **[dpkg list](packages.md#dpkg-list)** - All installed packages (paged)  _<sub>packages,dpkg,debian,inventory</sub>_
- **[updatedb](packages.md#updatedb)** - Refresh the locate database  _<sub>packages,locate,index</sub>_
- **[needrestart](packages.md#needrestart)** - Which services need restart after libs/kernel were upgraded  _<sub>packages,upgrade,restart,services,kernel</sub>_
- **[unattended dry-run](packages.md#unattended-dry-run)** - Verify what unattended-upgrades would install (no changes)  _<sub>packages,security,upgrades,unattended,verify</sub>_
- **[apt-listchanges](packages.md#apt-listchanges)** - Show changelogs for queued upgrades before you apt upgrade  _<sub>packages,upgrade,changelog,review</sub>_
- **[debsums check](packages.md#debsums-check)** - Detect modified or missing files from installed .deb packages  _<sub>packages,integrity,security,audit,debsums</sub>_
- **[All crontabs & timers](cron.md#all-crontabs--timers)** - User crontabs, /etc/cron.{d,hourly,daily,...}, anacron, systemd timers  _<sub>cron,scheduling,timers,audit,systemd</sub>_
- **[Edit / manage crontab](cron.md#edit--manage-crontab)** - Edit, list or remove a user's crontab (interactive picker)  _<sub>cron,scheduling,edit,interactive</sub>_
- **[Cron logs](cron.md#cron-logs)** - Last cron job executions from journalctl / syslog  _<sub>cron,logs,journal,audit,debug</sub>_
- **[yazi](files.md#yazi)** - Modern Rust file manager with image preview & async I/O  _<sub>files,manager,interactive,vim,preview,rust,async</sub>_
- **[Midnight Commander](files.md#midnight-commander)** - Two-pane orthodox file manager with built-in editor and shell  _<sub>files,manager,interactive,classic,ftp,sftp</sub>_
- **[superfile (spf)](files.md#superfile-spf)** - Pretty modern TUI file manager with multi-pane & previews (Go)  _<sub>files,manager,interactive,modern,go,preview,tui</sub>_
- **[nnn](files.md#nnn)** - Tiny, blazing-fast vim-keys file manager  _<sub>files,manager,interactive,minimal,vim</sub>_
- **[ranger](files.md#ranger)** - Three-pane vim-keys file manager with previews (Python)  _<sub>files,manager,interactive,vim,preview,python</sub>_
- **[lf](files.md#lf)** - Ranger-like file manager in Go (single binary, fast)  _<sub>files,manager,interactive,vim,preview,go</sub>_
- **[broot](files.md#broot)** - Tree-based fuzzy navigator with preview (Rust)  _<sub>files,manager,fuzzy,tree,rust,interactive</sub>_
- **[xplr](files.md#xplr)** - Hackable, minimal, fast Rust file manager with Lua config  _<sub>files,manager,interactive,vim,rust,lua,hackable</sub>_
- **[algif_aead (copy.fail)](hardening.md#algifaead-copyfail)** - Mitigate CVE-class kernel info-leak via AF_ALG / algif_aead  _<sub>security,kernel,cve,patch,af_alg,copyfail</sub>_
- **[kernel status](hardening.md#kernel-status)** - Show running kernel, taint flags, mitigations summary  _<sub>security,kernel,info,mitigations</sub>_
- **[CVE quick-check](hardening.md#cve-quick-check)** - Audit known-vulnerable versions of xz, openssh, polkit, sudo, cups  _<sub>security,cve,audit,versions</sub>_
- **[unattended-upgrades audit](hardening.md#unattended-upgrades-audit)** - Check + tune Debian/Ubuntu auto-security-updates (50unattended-upgrades, 20auto-upgrades)  _<sub>security,apt,auto-update,hardening,debian</sub>_
- **[sysctl hardening](hardening.md#sysctl-hardening)** - Audit/apply kernel runtime hardening (kptr, dmesg, kexec, fs.protected, userns)  _<sub>security,sysctl,kernel,hardening,lpe</sub>_
- **[SUID/SGID audit](hardening.md#suidsgid-audit)** - List SUID/SGID binaries, flag those NOT shipped by a dpkg package  _<sub>security,suid,audit,privesc</sub>_
- **[listening services](hardening.md#listening-services)** - Map TCP/UDP listeners to PID/binary - surface attack-surface  _<sub>security,network,audit,exposure</sub>_
- **[rsync helper](backup.md#rsync-helper)** - Mirror a directory with sane presets (excludes, archive mode, dry-run)  _<sub>backup,rsync,sync,mirror</sub>_
- **[restic status](backup.md#restic-status)** - Snapshots, repo stats, integrity check (read-only)  _<sub>backup,restic,snapshots,stats</sub>_
- **[restic backup](backup.md#restic-backup)** - Create an encrypted snapshot (interactive)  _<sub>backup,restic,snapshot,encrypted</sub>_
- **[rclone remotes](backup.md#rclone-remotes)** - Configured remotes with type and a usage hint  _<sub>backup,rclone,cloud,sync</sub>_
- **[tar.zst snapshot](backup.md#tarzst-snapshot)** - Quick compressed archive of a directory (zstd)  _<sub>backup,tar,zstd,snapshot,quick</sub>_
- **[lynis audit system](audit.md#lynis-audit-system)** - Full Lynis security audit (read-only)  _<sub>audit,security,scan,hardening,lynis</sub>_
- **[rkhunter / chkrootkit](audit.md#rkhunter--chkrootkit)** - Scan for rootkits, backdoors and known local exploits  _<sub>audit,rootkit,malware,scan,intrusion</sub>_
- **[SSH server audit](audit.md#ssh-server-audit)** - sshd_config effective settings + ssh-audit recommendations  _<sub>audit,ssh,sshd,hardening,security</sub>_
- **[SUID / SGID scan](audit.md#suid--sgid-scan)** - List every setuid / setgid binary, flag the unusual ones  _<sub>audit,suid,sgid,permissions,intrusion</sub>_
- **[sudoers listing](audit.md#sudoers-listing)** - Who has sudo, with what rules, and where it's defined  _<sub>audit,sudo,sudoers,permissions</sub>_
- **[Failed units](systemd.md#failed-units)** - systemd units currently in failed state  _<sub>systemd,services,health</sub>_
- **[List services](systemd.md#list-services)** - Running and enabled service units, side-by-side  _<sub>systemd,services,units,list</sub>_
- **[List timers](systemd.md#list-timers)** - systemd timers - when each one fires next, what it triggers  _<sub>systemd,timers,cron,scheduled</sub>_
- **[Boot blame](systemd.md#boot-blame)** - systemd-analyze - what slowed the last boot down  _<sub>systemd,boot,performance,analyze</sub>_
- **[Restart a service](systemd.md#restart-a-service)** - Pick a unit and restart it (with confirmation + post-status)  _<sub>systemd,services,restart,ops</sub>_
- **[bat](textfiles.md#bat)** - Syntax highlighting + git diff markers + line numbers  _<sub>text,files,view,syntax,bat,batcat</sub>_
- **[eza](textfiles.md#eza)** - ls with icons, git status, tree mode, colored types  _<sub>text,files,ls,eza,list</sub>_
- **[fd](textfiles.md#fd)** - Fast file finder, sane regex defaults, .gitignore-aware  _<sub>text,files,find,fd,search</sub>_
- **[ripgrep (rg)](textfiles.md#ripgrep-rg)** - Recursive grep, faster, .gitignore-aware, by default  _<sub>text,files,grep,ripgrep,search</sub>_
- **[fzf files](textfiles.md#fzf-files)** - Pick a file with fuzzy search + bat preview  _<sub>text,files,fuzzy,fzf,find,interactive</sub>_
- **[ouch](textfiles.md#ouch)** - Compress / extract any format (tar, zip, 7z, gz, zst, …) one CLI  _<sub>text,files,archive,compress,extract,ouch</sub>_
- **[unp](textfiles.md#unp)** - Universal "unpack anything" - tar, zip, 7z, rar, deb, rpm, dmg, ...  _<sub>text,files,archive,extract,unp</sub>_
- **[dust](textfiles.md#dust)** - Tree-shaped du, biggest first, no navigation needed  _<sub>disk,du,dust,report,size</sub>_
- **[cheat](help.md#cheat)** - Curated + personal cheatsheets, searchable from the CLI  _<sub>help,docs,cheat,reference</sub>_
- **[tldr](help.md#tldr)** - Community examples for any command, no scrolling through 30 KB of man  _<sub>help,docs,tldr,examples,reference</sub>_
- **[atuin](help.md#atuin)** - Magical shell history - SQLite-backed, fuzzy, optional sync  _<sub>help,history,atuin,shell,search,sync</sub>_
- **[fzf history](help.md#fzf-history)** - Fuzzy-search your full ~/.bash_history; copy or re-run  _<sub>help,history,fzf,shell,bash</sub>_
- **[hyperfine](benchmark.md#hyperfine)** - Statistical benchmark of one or many commands  _<sub>benchmark,perf,hyperfine,timing</sub>_
- **[stress-ng](benchmark.md#stress-ng)** - CPU/IO/VM/disk stress test (great with monitoring side-by-side)  _<sub>benchmark,stress,cpu,io,memory,load</sub>_
- **[fio](benchmark.md#fio)** - Sequential and random read/write throughput + IOPS  _<sub>benchmark,disk,io,iops,fio</sub>_
- **[iperf3](benchmark.md#iperf3)** - Throughput TCP/UDP between two hosts (server + client)  _<sub>benchmark,network,iperf,throughput</sub>_
- **[llmfit](ai.md#llmfit)** - Which LLMs fit this machine? Scores models vs CPU/RAM/GPU/VRAM  _<sub>ai,llm,gpu,vram,ollama,models,hardware</sub>_
- **[Add to .bashrc](setup.md#add-to-bashrc)** - Add bash3lper alias and PATH entry to ~/.bashrc  _<sub>install,shell,bashrc</sub>_
- **[Remove from .bashrc](setup.md#remove-from-bashrc)** - Strip bash3lper-related lines from ~/.bashrc (with backup)  _<sub>install,shell,bashrc,uninstall</sub>_
- **[Fix Bash3lper perm.](setup.md#fix-bash3lper-perm)** - Reset ownership and rwX perms of the project tree  _<sub>permissions,maintenance</sub>_
- **[Enable image preview](setup.md#enable-image-preview)** - Patch ranger rc.conf for chafa preview; verify yazi auto-detection  _<sub>setup,images,preview,ranger,yazi,chafa</sub>_
- **[Install modern Unix](setup.md#install-modern-unix)** - One-shot install of bat, eza, fd, ripgrep, fzf, tldr, dust, hyperfine, …  _<sub>setup,modern,bulk-install,modern-unix</sub>_
- **[tty-clock](misc.md#tty-clock)** - Big ASCII clock  _<sub>fun,clock</sub>_
- **[figlet](misc.md#figlet)** - ASCII-art text rendering with 460+ fonts (and optional lolcat)  _<sub>fun,ascii,banner,text,figlet,lolcat</sub>_
- **[lolcat](misc.md#lolcat)** - Rainbow-color any input. Pipe stdin through it for instant joy.  _<sub>fun,color,rainbow,pipe</sub>_
- **[chafa](misc.md#chafa)** - Render images, GIFs and videos as terminal art (sixel / kitty / ANSI)  _<sub>fun,images,ascii,sixel,terminal,chafa</sub>_
- **[Image browser](misc.md#image-browser)** - TUI image gallery - fuzzy filename search with live chafa preview  _<sub>fun,images,tui,browser,fzf,chafa</sub>_
- **[Translate (online)](misc.md#translate-online)** - translate-shell - Google/Bing/Yandex backends, zero config  _<sub>fun,language,translate,online,google,trans</sub>_
- **[Translate (offline)](misc.md#translate-offline)** - argos-translate - local neural translation, 100% offline  _<sub>fun,language,translate,offline,local,argos,privacy</sub>_
- **[rcconf live](misc.md#rcconf-live)** - Hybrid rcconf - toggle services enable/disable in a dialog TUI  _<sub>services,systemd,sysv,rcconf,toggle,interactive</sub>_
- **[About / Erreur32](misc.md#about--erreur32)** - About the author + ANSI banners (erreur32 + echosystem)  _<sub>about,info,banner,easter</sub>_
