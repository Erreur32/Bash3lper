# Bash3lper

```
 ______               __     ______ __
|   __ \.---.-.-----.|  |--.|__    |  |.-----.-----.----.
|   __ <|  _  |__ --||     ||__    |  ||  _  |  -__|   _|
|______/|___._|_____||__|__||______|__||   __|_____|__|
                                       |__|
```

[![ShellCheck](https://github.com/Erreur32/Bash3lper/actions/workflows/shellcheck.yml/badge.svg)](https://github.com/Erreur32/Bash3lper/actions/workflows/shellcheck.yml)

**A Linux server toolbox in one menu.** Press a letter, the tool runs. If it is
missing, Bash3lper offers to install it.

![Demo: browse the menus, install and run duf, btop and figlet, open the favorites](docs/demo/demo.gif)

- **134 tools, 20 categories**: system, network, logs, security, backup, modern Unix...
- **Nothing to install first**: plain Bash, each tool is added on demand
- **Search and favorites**: find any tool with `/`, pin it with `*`
- **Easy to extend**: drop a `.sh` file into `tools.d/`, it shows up in the menu

## Quick start

```bash
git clone https://github.com/Erreur32/Bash3lper.git
cd Bash3lper
sudo ./bash3lper
```

Root is required. Install commands mostly use `apt` (Debian, Ubuntu).
To get a `bashelper` alias, open **Bash3lper setup** (`3`), then **Add to .bashrc** (`a`).

## Keys

| Key | Action |
|-----|--------|
| `↑` `↓` then `Enter` | Navigate and open |
| a letter | Jump straight to a category or a tool |
| `/` | Search all tools, launch from the results |
| `*` | Main menu: open favorites. Tool list: pin or unpin |
| `+` | Install missing tools, one by one or all at once |
| `?` | Help, or the doc of a tool inside a list |
| `q` `Esc` `←` | Back, or quit from the main menu |

<details>
<summary><b>More keys, favorites and command line options</b></summary>

| Key | Action |
|-----|--------|
| `i` | Main menu: version, paths, runtime info |
| `d` | Main menu: switch to the `dialog` front-end |
| `Ctrl+C` | While a tool runs: stop it and return to the menu. In a menu: quit |

However you leave, the terminal is restored as it was before launch.

In a tool list, `*` marks the recommended tool of the category, `+` a favorite
and `x` a tool that is not installed yet. Favorites are stored in
`~/.config/bash3lper/favorites` (one `category/tool.sh` per line, safe to edit).

| Command | Description |
|---------|-------------|
| `./bash3lper` | Start the menu |
| `./bash3lper --no-banner` | Start without the ASCII banner |
| `./bash3lper --dial` | `dialog` front-end (`Bash3lper-dial.sh`) |
| `./bash3lper docs` | Regenerate `docs/tools/*.md` from the plugins |
| `./bash3lper --version` | Print the version |

</details>

## Tools

Click a category to unfold it. The key shown is the one to press in the main
menu, and ★ marks the recommended tool. Full docs: [docs/tools/INDEX.md](docs/tools/INDEX.md).

<details>
<summary><kbd>s</kbd> <b>System</b> (9): live stats, OS, hardware, memory, sessions</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `u` | Quick stats (live) | Live dashboard - load/CPU/temps/RAM/disks/uptime, auto-refresh |
| `o` | OS info | Kernel, distro release, hardware platform, CPU, virt |
| `h` | Hardware (lshw) | Detailed hardware tree (CPU, memory, disks, NICs, USB, PCI) |
| `p` | Uptime | Boot time, load averages, logged-in users |
| `s` | Hostname & DNS | Local name, FQDN, IPs, DNS servers, default route |
| `m` | Memory info | Free/used/cached RAM, swap, top memory consumers |
| `w` | Who is online | Currently logged-in users (TTY, login time, source, idle, cmd) |
| `l` | Last logins | Recent login history from `/var/log/wtmp` + reboots + bad attempts |
| `n` | Monitor32 -a | Bash3lper consolidated dashboard (system+net+disk+services) |

[Full docs](docs/tools/system.md) · `tools.d/01-system/`

</details>

<details>
<summary><kbd>m</kbd> <b>Monitoring</b> (13): htop, btop, btm, glances, lazydocker, viddy</summary>

`bin/viddy` is bundled (x86-64 static), so the modern `watch` works out of the box.

| Key | Tool | Description |
|:---:|------|-------------|
| `h` | htop | Interactive process viewer (de-facto top replacement) |
| `p` | procs | Modern `ps` - colored columns, fixed alignment, fzf-style search |
| `b` | btop★ | Modern resource monitor - C++ successor of bpytop |
| `o` | bottom (btm) | Modern top with widgets - CPU, RAM, net, disks, GPU, tree |
| `l` | lazydocker | TUI for Docker - containers, images, volumes, logs, stats |
| `y` | bpytop | Python predecessor of btop (same UI, lighter dependency) |
| `g` | Glances | Cross-platform Python monitor (CPU/mem/disk/net/sensors/docker) |
| `t` | gtop | Graphical (charts) terminal monitor (Node.js) |
| `v` | vtop | Activity Monitor for the terminal (Node.js) |
| `s` | s-tui | Stress-Terminal UI - CPU temperature, frequency and power graphs |
| `a` | ttyload | Color graph of system load averages over time |
| `i` | viddy | Modern `watch` - live diff highlighting, time-machine playback |
| `w` | watch | Run a command periodically, refresh the screen each tick (procps) |

[Full docs](docs/tools/monitoring.md) · `tools.d/02-monitoring/`

</details>

<details>
<summary><kbd>n</kbd> <b>Network</b> (9): bmon, iftop, nethogs, gping, bandwhich, croc</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `b` | bmon★ | Per-interface bandwidth monitor (auto-selects default-route iface) |
| `n` | nload | Real-time bandwidth graph per interface |
| `i` | iftop | Bandwidth usage per host pair, like top for traffic |
| `e` | nethogs | Bandwidth grouped by **process** (not host) |
| `v` | vnstat | Long-term traffic accounting (hourly/daily/monthly) |
| `s` | speedometer | Animated progress bars for tx/rx |
| `g` | gping | Ping with a real-time chart (multi-host comparison) |
| `a` | bandwhich | Live per-process / per-connection bandwidth (TUI, sudo auto) |
| `c` | croc | End-to-end encrypted file transfer between any two computers |

[Full docs](docs/tools/network.md) · `tools.d/03-network/`

</details>

<details>
<summary><kbd>e</kbd> <b>Network diag</b> (12): ss, mtr, dig, nmap, tcpdump, curl, xh</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `s` | ss listening | Listening TCP/UDP sockets with PID (modern `netstat`) |
| `w` | witr port owner | "Who is on this port?" - PID + process name for a given TCP/UDP port |
| `i` | ipcalc | IP / CIDR subnet calculator - net, broadcast, range, hosts |
| `m` | mtr★ | Continuous traceroute + ping per hop |
| `d` | dig | DNS lookup (BIND utilities) |
| `o` | dog | Modern dig: colors + JSON, friendlier syntax |
| `t` | traceroute | Trace network path to a host |
| `n` | nmap localhost | Quick port scan of the local machine |
| `c` | tcpdump 50 packets | Capture and decode 50 packets on the active interface |
| `p` | ping | Send 4 ICMP echo requests |
| `u` | curl -I (HTTP head) | Fetch HTTP headers only |
| `x` | xh | curl/HTTPie replacement (colors, JSON, fast) |

[Full docs](docs/tools/netdiag.md) · `tools.d/04-netdiag/`

</details>

<details>
<summary><kbd>k</kbd> <b>Disk</b> (6): ncdu, duf, big files, lsof, progress</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `n` | ncdu★ | Interactive disk usage analyzer (`-x`, no cross-mount) |
| `d` | duf | Pretty `df` replacement, colored, grouped |
| `f` | df -hT | Mounted filesystems with type and free space |
| `b` | Big files in /var/log | Top 10 largest files - humanized + severity-colored |
| `l` | lsof open files | Open files & sockets - `-wnP`, human SIZE/OFF, bat-paged |
| `p` | progress | Coreutils progress watcher - cp / mv / dd / tar / gzip etc. |

[Full docs](docs/tools/disk.md) · `tools.d/05-disk/`

</details>

<details>
<summary><kbd>l</kbd> <b>Logs</b> (7): lnav, journalctl, dmesg, multitail</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `l` | lnav★ | Log navigator with syntax-aware queries (SQL on logs) |
| `j` | journalctl -xe | Recent system logs with explanations |
| `o` | journalctl -f | Follow systemd journal live (Ctrl-C to stop) |
| `u` | journalctl errors | Errors and worse since boot |
| `d` | dmesg -T | Kernel ring buffer with human timestamps |
| `m` | multitail | Tail multiple files in split panes with coloring |
| `t` | tail -f syslog | `tail -F /var/log/syslog`, or the journal without rsyslog |

[Full docs](docs/tools/logs.md) · `tools.d/06-logs/`

</details>

<details>
<summary><kbd>c</kbd> <b>Security</b> (6): fail2ban, ufw, logins, sudo grant</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `f` | fail2ban status | Active jails + per-jail counters + banned IPs (colored) |
| `u` | ufw status | Uncomplicated firewall status (verbose) |
| `l` | Last logins | `last -F` (recent successful logins) - colored |
| `a` | Failed logins | `lastb -F` (failed login attempts, root only) - colored |
| `w` | w | Active sessions and what each user is running - colored |
| `g` | Grant sudo (Bash3lper) | Allow a non-root user to run `bash3lper` via `sudo` |

[Full docs](docs/tools/security.md) · `tools.d/07-security/`

</details>

<details>
<summary><kbd>p</kbd> <b>Packages</b> (9): apt, dpkg, needrestart, debsums</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `a` | apt update | Refresh package lists and show upgradable packages |
| `p` | apt upgrade | Upgrade all packages, prune leftovers |
| `i` | Install essentials | Curated install groups (monitoring, network, build, utils, security) |
| `d` | dpkg list | All installed packages (paged) |
| `u` | updatedb | Refresh the locate database |
| `n` | needrestart | Which services need restart after libs/kernel were upgraded |
| `t` | unattended dry-run | Verify what unattended-upgrades would install (no changes) |
| `l` | apt-listchanges | Show changelogs for queued upgrades |
| `e` | debsums check | Detect modified or missing files from installed `.deb` packages |

[Full docs](docs/tools/packages.md) · `tools.d/08-packages/`

</details>

<details>
<summary><kbd>r</kbd> <b>Cron</b> (3): all crontabs and timers, edit, logs</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `a` | All crontabs & timers | User crontabs, `/etc/cron.{d,hourly,daily,...}`, anacron, systemd timers |
| `e` | Edit / manage crontab | Edit, list or remove a user's crontab (interactive picker) |
| `c` | Cron logs | Last cron job executions from `journalctl` / syslog |

[Full docs](docs/tools/cron.md) · `tools.d/09-cron/`

</details>

<details>
<summary><kbd>f</kbd> <b>File managers</b> (8): yazi, mc, superfile, nnn, ranger, lf, broot, xplr</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `y` | yazi★ | Modern Rust file manager with image preview & async I/O |
| `m` | Midnight Commander | Two-pane orthodox file manager with built-in editor and shell |
| `s` | superfile (spf) | Modern Go TUI, multi-pane + previews + auto-fix-config |
| `n` | nnn | Tiny, blazing-fast vim-keys file manager |
| `r` | ranger | Three-pane vim-keys file manager with previews (Python) |
| `l` | lf | Ranger-like file manager in Go (single binary, fast) |
| `b` | broot | Tree-based fuzzy navigator with preview (Rust) |
| `x` | xplr | Hackable, minimal, fast Rust file manager with Lua config |

[Full docs](docs/tools/files.md) · `tools.d/10-files/`

</details>

<details>
<summary><kbd>h</kbd> <b>Hardening (CVE mitigations)</b> (7): kernel, CVE check, sysctl, SUID, auto-updates</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `a` | algif_aead (copy.fail)★ | Mitigate CVE-class kernel info-leak via AF_ALG / algif_aead |
| `k` | kernel status | Show running kernel, taint flags, mitigations summary |
| `c` | CVE quick-check | Audit known-vulnerable versions of xz, openssh, polkit, sudo, cups |
| `u` | unattended-upgrades audit | Check + tune Debian/Ubuntu auto-security-updates (50unattended-upgrades, 20auto-upgrades) |
| `s` | sysctl hardening | Audit/apply kernel hardening; userns/kexec locks only on explicit yes |
| `i` | SUID/SGID audit | Lists SUID/SGID binaries; flags those NOT shipped by a `dpkg` package |
| `l` | listening services | Map TCP/UDP listeners to PID/binary - surface attack-surface |

[Full docs](docs/tools/hardening.md) · `tools.d/11-hardening/`

</details>

<details>
<summary><kbd>b</kbd> <b>Backup &amp; sync</b> (5): rsync, restic, rclone, tar.zst</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `r` | rsync helper★ | Mirror a dir with sane presets (home/etc/custom) + dry-run gate |
| `e` | restic status | Snapshots, repo stats, integrity check (read-only) |
| `s` | restic backup | Create an encrypted snapshot (interactive) |
| `c` | rclone remotes | Configured remotes with type and a usage hint |
| `t` | tar.zst snapshot | Private zstd archive (xattrs, ACLs) in `/var/backups/bash3lper` |

[Full docs](docs/tools/backup.md) · `tools.d/12-backup/`

</details>

<details>
<summary><kbd>a</kbd> <b>Audit &amp; scan</b> (5): lynis, rkhunter, ssh-audit, sudoers</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `l` | lynis audit system★ | Full Lynis security audit (read-only) - hardening index + suggestions |
| `r` | rkhunter / chkrootkit | Scan for rootkits, backdoors and known local exploits |
| `s` | SSH server audit | `sshd -T` effective config + ssh-audit recommendations |
| `u` | SUID / SGID scan | List every setuid/setgid binary; flag those outside known-good list |
| `d` | sudoers listing | Who has sudo, with what rules, and where it's defined |

[Full docs](docs/tools/audit.md) · `tools.d/13-audit/`

</details>

<details>
<summary><kbd>y</kbd> <b>systemd</b> (5): failed units, services, timers, boot blame</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `f` | Failed units★ | systemd units currently in failed state |
| `l` | List services | Running and enabled service units, side-by-side |
| `i` | List timers | systemd timers - when each one fires next, what it triggers |
| `b` | Boot blame | `systemd-analyze` - what slowed the last boot down |
| `r` | Restart a service | Pick a unit, retype to confirm, restart, show post-status |

[Full docs](docs/tools/systemd.md) · `tools.d/14-systemd/`

</details>

<details>
<summary><kbd>t</kbd> <b>Text &amp; Files</b> (8): bat, eza, fd, ripgrep, fzf, ouch, dust</summary>

The "modern Unix" pack. Debian-renamed binaries (`batcat`, `fdfind`) are handled.

| Key | Tool | Description |
|:---:|------|-------------|
| `b` | bat★ | Pretty cat - syntax highlighting + git diff markers + line numbers |
| `e` | eza | `ls` with icons, git status, tree mode, colored types |
| `f` | fd | Fast file finder, sane regex defaults, `.gitignore`-aware |
| `r` | ripgrep (rg) | Recursive grep, faster, `.gitignore`-aware by default |
| `z` | fzf files | Pick a file with fuzzy search + bat preview |
| `o` | ouch | Compress / extract any format (tar, zip, 7z, gz, zst…) one CLI |
| `u` | unp | Universal "unpack anything" - tar, zip, 7z, rar, deb, rpm, dmg, ... |
| `d` | dust | Tree-shaped `du`, biggest first, no navigation needed |

[Full docs](docs/tools/textfiles.md) · `tools.d/15-textfiles/`

</details>

<details>
<summary><kbd>H</kbd> <b>Help</b> (4): cheat, tldr, atuin, fzf history</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `c` | cheat★ | Curated + personal cheatsheets, searchable from the CLI |
| `t` | tldr | Community examples for any command (no scrolling 30 KB of `man`) |
| `a` | atuin | Magical shell history - SQLite-backed, fuzzy, optional sync |
| `f` | fzf history | Fuzzy-search your full `~/.bash_history`; copy or re-run |

[Full docs](docs/tools/help.md) · `tools.d/16-help/`

</details>

<details>
<summary><kbd>B</kbd> <b>Benchmark</b> (4): hyperfine, stress-ng, fio, iperf3</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `h` | hyperfine★ | Statistical benchmark of one or many commands |
| `s` | stress-ng | CPU/IO/VM/disk stress test (4 canned profiles) |
| `f` | fio | Read/write throughput + IOPS (4 profiles), in `/var/tmp`, never tmpfs |
| `i` | iperf3 | Throughput TCP/UDP between two hosts (server + client interactive) |

[Full docs](docs/tools/benchmark.md) · `tools.d/17-benchmark/`

</details>

<details>
<summary><kbd>A</kbd> <b>AI (LLM)</b> (1): llmfit</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `l` | llmfit★ | Which LLMs fit this machine: TUI, fit table, recommendations, one model |

[Full docs](docs/tools/ai.md) · `tools.d/18-ai/`

</details>

<details>
<summary><kbd>3</kbd> <b>Bash3lper setup</b> (5): .bashrc, permissions, modern Unix pack</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `a` | Add to .bashrc | Add `bashelper` alias and PATH entry to `~/.bashrc` |
| `r` | Remove from .bashrc | Remove only the block *Add* wrote (with backup), your lines stay |
| `f` | Fix Bash3lper perm. | Reset ownership and `rwX` perms of the project tree |
| `e` | Enable image preview | Patch ranger `rc.conf` (chafa/ueberzug/w3m, version-aware) + yazi |
| `i` | Install modern Unix | One-shot apt install of the modern toolkit + Debian symlinks |

[Full docs](docs/tools/setup.md) · `tools.d/98-setup/`

</details>

<details>
<summary><kbd>M</kbd> <b>Misc</b> (8): clock, figlet, chafa, offline translation</summary>

| Key | Tool | Description |
|:---:|------|-------------|
| `t` | tty-clock | Big ASCII clock |
| `f` | figlet | ASCII-art text rendering with 380+ fonts (and optional lolcat) |
| `l` | lolcat | Rainbow-color any input. Pipe stdin through it for instant joy. |
| `c` | chafa | Render images, GIFs and videos as terminal art (sixel/kitty/ANSI) |
| `i` | Image browser | TUI gallery - fuzzy filename search with live chafa preview |
| `r` | Translate (offline) | `argos-translate` - local neural translation, 100% offline |
| `o` | rcconf live | Hybrid rcconf (systemd + sysv) - toggle services in a `dialog` TUI |
| `a` | About / Erreur32 | About the author + ANSI banners |

[Full docs](docs/tools/misc.md) · `tools.d/99-misc/`

</details>

## Going further

<details>
<summary><b>Configuration</b></summary>

Optional config at `~/.config/bash3lper/config` (auto-stubbed on first run).
All keys are optional - defaults are auto-detected.

```sh
# Force a specific network interface (default: first non-lo route)
BASH3LPER_IFACE=ens3

# Hosts pinged by Monitor32 (default: 8.8.8.8 1.1.1.1)
BASH3LPER_PING_HOSTS="8.8.8.8 1.1.1.1"

# Live-stats refresh interval in seconds (default: 2)
BASH3LPER_STATS_INTERVAL=1

# bmon: force interface (default: from default-route)
BASH3LPER_BMON_IFACE=eth0

# argos-translate (offline): override binary path
BASH3LPER_ARGOS_BIN=/path/to/argos-translate

# Skip the ASCII banner this run (also: ./bash3lper --no-banner)
BASH3LPER_NO_BANNER=1

# Where the action history (and crontab backups) go; a leading ~ is expanded
# (default: ~/.bash3lper/history.log)
BASH3LPER_HISTORY_DIR=~/.bash3lper
```

</details>

<details>
<summary><b>Add your own tool</b></summary>

Drop a file in `tools.d/<NN>-<category>/<NN>-<name>.sh`:

```bash
#!/usr/bin/env bash
# title:    My tool
# desc:     One-line description shown in the menu
# requires: somecli                # space-separated commands (NOT comma)
# install:  apt install somecli    # printed when missing, runnable on demand
# cmd:      somecli --flag         # green column shown next to the title
# tags:     custom,demo
# best:     yes                    # optional: marks the recommended default
# doc: |
#   Free-form longer description used by `?` help and docs gen.
# examples:
#   somecli --flag VALUE

run() {
    somecli --flag
}
```

The hotkey is auto-assigned by `lib/menu.sh:_menu_pick_hotkey` (first free
lowercase letter of the title, then uppercase, then any free alphanumeric).
Drop into a *new* category by making a `tools.d/NN-name/` directory and
adding `[name]="Pretty Label"` in `lib/plugin.sh:BASH3LPER_CATEGORY_LABELS`.

The pre-commit hook auto-regenerates `docs/tools/*.md` and stages them.
It also runs [ShellCheck](https://www.shellcheck.net/) (`apt install shellcheck`)
on the shell scripts of the commit and blocks it on any warning; skip once
with `git commit --no-verify`. The CI runs ShellCheck on every script at
error level (to be raised to warning once the older scripts are cleaned up).

How a plugin runs (keep it in mind when writing one):

- `run` is called in a subshell with `set -u -o pipefail` inherited: give
  every `local` a value (`local x=""`) and avoid `cmd | head | grep -q`
  checks, which SIGPIPE can turn into a false "not found".
- `exit` and `trap` inside a plugin only affect that subshell.
- Ctrl+C stops the plugin and returns to the menu; the cursor is visible
  while it runs.
- An `install:` line is run as a shell command by the menu. For a hint
  that is not a command, wrap it in parentheses: `(see https://...)`.

</details>

<details>
<summary><b>Repository layout</b></summary>

```
.
├── bash3lper                # main entry point (sources lib/, runs the TUI)
├── Bash3lper-dial.sh        # dialog/whiptail front-end
├── VERSION                  # version source of truth
├── header                   # shared colors + version banner
├── erreur32.txt             # ANSI banner displayed by [M] About
├── echo-ban.txt             # ANSI banner displayed by [M] About
├── install-script-git.sh    # bulk-clone a list of security tools
├── bin/
│   └── viddy                # bundled x86-64 static binary (modern `watch`)
├── lib/
│   ├── version.sh           # reads VERSION → exports BASH3LPER_VERSION
│   ├── system.sh            # is_root, has_cmd, detect_iface, log_action
│   ├── colors.sh            # tput color palette
│   ├── config.sh            # ~/.config/bash3lper/config loader
│   ├── ui.sh                # banners, prompts, single-key reader
│   ├── plugin.sh            # tools.d/ discovery & metadata parser
│   ├── favorites.sh         # pinned-tools persistence
│   ├── menu.sh              # categories, tool list, search, install-missing
│   └── docs-gen.sh          # docs/tools/*.md generator
├── tools.d/                 # plugins - one .sh per tool, organized by NN-category
├── scripts/                 # bundled helper shell scripts called by some tools
├── docs/tools/              # auto-generated tool documentation
├── docs/demo/               # README demo GIF and the VHS script that records it
├── .githooks/pre-commit     # ShellChecks staged scripts, regenerates docs/tools/
│                            #   enable once: git config core.hooksPath .githooks
├── .githooks/shell-files    # lists the tracked shell scripts (hook + CI)
├── .github/workflows/       # CI: ShellCheck on every push and pull request
└── figlet-fonts/            # bundled figlet fonts (365 .flf)
```

</details>

## License & credits

[MIT](LICENSE). Author: **Erreur32**, <https://echosystem.fr/erreur32>.
Inspired by `grabsysinfo.sh` from Vivek Gite.

<details>
<summary><b>Say hi</b></summary>

```
                   @@@@@@@@@@@@@@@@@@@@@@@@@@@@
              @@@@@@@@@@@$$==!!!!!!!!**==##@@@@@@@@@
            @@@@@@@##**::--,,,,,,,,,,,,,,--!!$$@@@@@@@
        @@@@@@@@@==::,,,,,,,,,,,,,,,,,,,,,,,,,,!!!##@@@@@@
      @@@@@@##!!!,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,--$$@@@@@@
      @@@@##;;,,,,,,,,,,,,,--;;!!!!;;::--,,,,,,,,,,,,,==@@@@
    ##@@@@;;,,,,,,,,,,,--!!==$$########$$;;,,,,,,,,,,,,,$$@@@@
  !!##@@**,,,,,,,,,,,::**$$$$$$########@@##**,,,,,,,,,..::##@@@@
  $$@@$$--,,,,,,,,,--**==$$$$$$######@@@@####!!,,,,,,,,,..!!@@@@
--##@@!!.........,,!!**==$$$$$$##############$$:::........,,##@@@@
**@@##,,......,,,;;****==$$$$$$################***,,........**@@@@
==@@**...........;;****====$$$$$$############$$===,,........::@@@@
$$@@;;...........;;!!******==$$$$$$$$##$$$$$$$$===--........,,##@@
$$@@--...........;;!!;;,,....::==$$==;;,,..,,;;!!!,,..........$$@@
$$@@--  .........::::          ,,!!,,          ---,,..........==@@
####,,        ...::..            ,,      ..       ,,          ==@@
####,,        ...::..            ,,      ..       ,,          ==@@
$$@@,,        ...::--          ,,!!,,          ---,,          ==@@
$$@@--        ...::;;::,,....::!!****::..,,--;;!!!--        ..$$@@
==@@;;        ,,,::::;;;;;;!!!!;;::!!**!!****!!!!!;;..      ..##@@
!!@@**        ,,,::::::;;;;;;;;,,..::!!!!!!!!!!!!!;;..      --@@@@
::####..      ...--::::::;;;;--....,,;;;;;;;;;;;;;--        **@@@@
  ==@@;;         ..----::::::::::::;;;;;;;;;;::---        ,,##@@@@
  ;;##$$..           ..----::::::::::::::;;--..           !!@@@@
  ..==@@!!             ..--------::--::::--             --##@@##
    ::##@@::             ----,,----,,----,,           ..$$@@@@
      ;;####--             ..    ..  ..             ..==@@@@$$
        !!####:::                                 ,,$$@@@@##
          !!##@@@**,,                          ;;;##@@####
            ;;$$$@@##!!,,                ..;;$$@@@@@##==
              ---**##@@@@$$**;;::::;;!!==##@@@@###==;;
                   ::**$$##@@@@@@@@@@@@@@##$$**;;;
                       ,,;;!!**======**!!;;,,
```

</details>
