# Bash3lper

```
 ______               __     ______ __
|   __ \.---.-.-----.|  |--.|__    |  |.-----.-----.----.
|   __ <|  _  |__ --||     ||__    |  ||  _  |  -__|   _|
|______/|___._|_____||__|__||______|__||   __|_____|__|
                                       |__|
```

Linux server toolbox - a single-key TUI that wraps the system, monitoring,
network, security and "modern Unix" commands you actually use, with on-demand
install for anything missing.

> 90+ tools across 19 categories · zero deps to start (everything else is
> auto-installed on demand) · plugin-based: drop a `.sh` into `tools.d/` and
> it shows up.

---

## Install / run

```bash
git clone https://github.com/Erreur32/Bash3lper.git
cd Bash3lper
chmod +x bash3lper Bash3lper-dial.sh
sudo ./bash3lper
```

Optional: from the menu, **Bash3lper setup → Add to .bashrc** registers a
`bashelper` alias and adds the project to your `PATH`.

### Entry points

| Command                 | Description                                         |
|-------------------------|-----------------------------------------------------|
| `./bash3lper`           | Plugin-based TUI (default)                          |
| `./bash3lper --dial`    | `dialog`/`whiptail` front-end (`Bash3lper-dial.sh`) |
| `./bash3lper docs`      | (Re)generate `docs/tools/*.md` from plugins         |
| `./bash3lper --version` | Print current version                               |

---

## Look & feel

```
      M A I N - M E N U

  Categories
  > [s]    System
    [m]    Monitoring
    [n]    Network
    [e]    Network diag
    [d]    Disk
    [l]    Logs
    [c]    Security
    [p]    Packages
    [r]    Cron
    [f]    File managers
    [h]    Hardening (CVE mitigations)
    [b]    Backup & sync
    [a]    Audit & scan
    [y]    systemd
    [t]    Text & Files
    [H]    Help
    [B]    Benchmark
    [S]    Bash3lper setup
    [M]    Misc

  [Up/Dn] navigate  [Enter] select  [letter] hotkey  [*] favorites
  [/] search  [d] dialog  [+] install  [i] info  [?] help  [q] quit
```

Inside a category each tool gets a single-letter hotkey, a colored marker
(`*` recommended of its category, `+` you've pinned it as a favorite), the
underlying shell command in green, and a short description.

### Global hotkeys

| Key             | Where       | Action                                   |
|-----------------|-------------|------------------------------------------|
| `↑/↓`           | any menu    | Navigate                                 |
| `Enter` / `→`   | any menu    | Open / launch                            |
| `←` / `Esc` / `q` | any menu  | Back / quit                              |
| `*`             | tool list   | **Pin / unpin** this tool as a favorite  |
| `*`             | main menu   | Open the **Favorites** menu              |
| `/`             | main menu   | Search all tools, launch from the results |
| `+`             | main menu   | Bulk-install every missing tool          |
| `d`             | main menu   | Switch to `dialog` front-end             |
| `i`             | main menu   | About / info                             |
| `?`             | tool list   | Show full doc for the tool under cursor  |
| `Ctrl+C`        | running tool | Stop the tool only, back to the menu    |
| `Ctrl+C`        | any menu    | Quit Bash3lper                           |

Whatever way you leave (`q`, `Ctrl+C`, an error), the terminal is restored
as it was before launch: cursor visible again and `stty` settings put back.

### Favorites (pinned tools)

Press **`*`** on any tool to pin it. From the main menu, hit **`*`** again
to get a flat menu of every pinned tool - the tool you live in is one keystroke
away regardless of which sub-menu it lives in. Storage:
`~/.config/bash3lper/favorites` (one `category/tool.sh` per line; safe to
hand-edit).

Search (**`/`**) shows its hits in the same kind of list: launch a tool,
install it, pin it or read its doc straight from the results.

---

## Categories

> 📚 Auto-generated catalog with full per-tool docs:
> **[docs/tools/INDEX.md](docs/tools/INDEX.md)**

Hotkeys are the first free letter of the label. The numbers below count
both the tools shipped with the menu and the optional ones it'll offer to
install.

| Cat           | #  | What's inside                                                  |
|---------------|---:|----------------------------------------------------------------|
| System        |  8 | OS, kernel, host, memory, sessions, **live stats dashboard**   |
| Monitoring    | 11 | htop / btop / btm / glances / **viddy** + bundled binary       |
| Network       |  9 | bandwidth (bmon/iftop/nethogs), gping, bandwhich, vnstat       |
| Network diag  | 10 | ss, mtr, dig, dog, traceroute, nmap, tcpdump, ping, curl, xh   |
| Disk          |  5 | ncdu, duf, df, big files in /var/log, lsof                     |
| Logs          |  7 | lnav, journalctl (recent/follow/errors), dmesg, multitail      |
| Security      |  6 | fail2ban, ufw, last/lastb, w, sudo grant                       |
| Packages      |  9 | apt update/upgrade/essentials, dpkg, needrestart, debsums…     |
| Cron          |  3 | All crontabs+timers, edit/manage, cron logs                    |
| File managers |  8 | yazi (best), mc, superfile, nnn, ranger, lf, broot, xplr       |
| Hardening     |  6 | algif/CVE-mitigations, kernel status, sysctl, SUID, listening  |
| Backup & sync |  5 | rsync helper, restic status/backup, rclone, tar.zst snapshot   |
| Audit & scan  |  5 | lynis, rkhunter/chkrootkit, ssh-audit, SUID scan, sudoers      |
| systemd       |  5 | failed units, list services, list timers, blame, restart       |
| Text & Files  |  7 | bat, eza, fd, ripgrep, fzf-files, ouch, dust                   |
| Help          |  3 | cheat (best), tldr, fzf-history                                |
| Benchmark     |  4 | hyperfine, stress-ng, fio, iperf3                              |
| AI (LLM)      |  1 | llmfit: which LLMs fit this machine (CPU/RAM/GPU/VRAM)         |
| B. setup      |  5 | bashrc add/remove, fix-perms, image preview, modern-unix bulk  |
| Misc          |  8 | clock, figlet, lolcat, chafa, image browser, translate, rcconf |

### `[s]` System - `tools.d/01-system/` · [docs](docs/tools/system.md)

| Key | Tool               | Description                                                       |
|-----|--------------------|-------------------------------------------------------------------|
| `q` | Quick stats (live) | Live dashboard - load/CPU/temps/RAM/disks/uptime, auto-refresh    |
| `o` | OS info            | Kernel, distro release, hardware platform, CPU, virt              |
| `u` | Uptime             | Boot time, load averages, logged-in users                         |
| `h` | Hostname & DNS     | Local name, FQDN, IPs, DNS servers, default route                 |
| `m` | Memory info        | Free/used/cached RAM, swap, top memory consumers                  |
| `w` | Who is online      | Currently logged-in users (TTY, login time, source, idle, cmd)    |
| `l` | Last logins        | Recent login history from `/var/log/wtmp` + reboots + bad attempts|
| `n` | Monitor32 -a       | Bash3lper consolidated dashboard (system+net+disk+services)       |

### `[m]` Monitoring - `tools.d/02-monitoring/` · [docs](docs/tools/monitoring.md)

Includes a bundled `bin/viddy` (8.5 MB, x86-64 static) so the modern
`watch` works out of the box.

| Key | Tool         | Description                                                              |
|-----|--------------|--------------------------------------------------------------------------|
| `h` | htop         | Interactive process viewer (de-facto top replacement)                    |
| `p` | procs        | Modern `ps` - colored columns, fixed alignment, fzf-style search         |
| `b` | btop         | Modern resource monitor - C++ successor of bpytop                        |
| `o` | bottom (btm) | Modern top with widgets - CPU, RAM, net, disks, GPU, tree                |
| `y` | bpytop       | Python predecessor of btop (same UI, lighter dependency)                 |
| `g` | Glances      | Cross-platform Python monitor (CPU/mem/disk/net/sensors/docker)          |
| `t` | gtop         | Graphical (charts) terminal monitor (Node.js)                            |
| `v` | vtop         | Activity Monitor for the terminal (Node.js)                              |
| `s` | s-tui        | Stress-Terminal UI - CPU temperature, frequency and power graphs         |
| `l` | ttyload      | Color graph of system load averages over time                            |
| `i` | viddy        | Modern `watch` - live diff highlighting, time-machine playback           |

### `[n]` Network - `tools.d/03-network/` · [docs](docs/tools/network.md)

| Key | Tool        | Description                                                       |
|-----|-------------|-------------------------------------------------------------------|
| `b` | bmon★       | Per-interface bandwidth monitor (auto-selects default-route iface)|
| `n` | nload       | Real-time bandwidth graph per interface                           |
| `i` | iftop       | Bandwidth usage per host pair, like top for traffic               |
| `e` | nethogs     | Bandwidth grouped by **process** (not host)                       |
| `v` | vnstat      | Long-term traffic accounting (hourly/daily/monthly)               |
| `s` | speedometer | Animated progress bars for tx/rx                                  |
| `t` | netwatch    | Real-time per-host throughput                                     |
| `g` | gping       | Ping with a real-time chart (multi-host comparison)               |
| `a` | bandwhich   | Live per-process / per-connection bandwidth (TUI, sudo auto)     |

### `[e]` Network diag - `tools.d/04-netdiag/` · [docs](docs/tools/netdiag.md)

| Key | Tool                | Description                                           |
|-----|---------------------|-------------------------------------------------------|
| `s` | ss listening        | Listening TCP/UDP sockets with PID (modern `netstat`) |
| `m` | mtr                 | Continuous traceroute + ping per hop                  |
| `d` | dig                 | DNS lookup (BIND utilities)                           |
| `o` | dog                 | Modern dig: colors + JSON, friendlier syntax          |
| `t` | traceroute          | Trace network path to a host                          |
| `n` | nmap localhost      | Quick port scan of the local machine                  |
| `c` | tcpdump 50 packets  | Capture and decode 50 packets on the active interface |
| `p` | ping                | Send 4 ICMP echo requests                             |
| `u` | curl -I             | Fetch HTTP headers only                               |
| `x` | xh                  | curl/HTTPie replacement (colors, JSON, fast)          |

### `[k]` Disk - `tools.d/05-disk/` · [docs](docs/tools/disk.md)

| Key | Tool                  | Description                                                |
|-----|-----------------------|------------------------------------------------------------|
| `n` | ncdu★                 | Interactive disk usage analyzer (`-x`, no cross-mount)     |
| `d` | duf                   | Pretty `df` replacement, colored, grouped                  |
| `f` | df -hT                | Mounted filesystems with type and free space               |
| `b` | Big files in /var/log | Top 10 largest files - humanized + severity-colored        |
| `l` | lsof open files       | Open files & sockets - `-wnP`, human SIZE/OFF, bat-paged   |

### `[l]` Logs - `tools.d/06-logs/` · [docs](docs/tools/logs.md)

| Key | Tool              | Description                                              |
|-----|-------------------|----------------------------------------------------------|
| `l` | lnav★             | Log navigator with syntax-aware queries (SQL on logs)    |
| `j` | journalctl -xe    | Recent system logs with explanations                     |
| `o` | journalctl -f     | Follow systemd journal live (Ctrl-C to stop)             |
| `u` | journalctl errors | Errors and worse since boot                              |
| `d` | dmesg -T          | Kernel ring buffer with human timestamps                 |
| `m` | multitail         | Tail multiple files in split panes with coloring         |
| `t` | tail -f syslog    | `tail -F /var/log/syslog`, or the journal without rsyslog |

### `[c]` Security - `tools.d/07-security/` · [docs](docs/tools/security.md)

| Key | Tool            | Description                                                |
|-----|-----------------|------------------------------------------------------------|
| `f` | fail2ban status | Active jails + per-jail counters + banned IPs (colored)    |
| `u` | ufw status      | Uncomplicated firewall status (verbose)                    |
| `l` | Last logins     | `last -F` (recent successful logins) - colored             |
| `i` | Failed logins   | `lastb -F` (failed login attempts, root only) - colored    |
| `w` | w               | Active sessions and what each user is running - colored    |
| `g` | Grant sudo      | Allow a non-root user to run `bash3lper` via `sudo`        |

### `[p]` Packages - `tools.d/08-packages/` · [docs](docs/tools/packages.md)

| Key | Tool               | Description                                                          |
|-----|--------------------|----------------------------------------------------------------------|
| `a` | apt update         | Refresh package lists and show upgradable packages                   |
| `p` | apt upgrade        | Upgrade all packages, prune leftovers                                |
| `i` | Install essentials | Curated install groups (monitoring, network, build, utils, security) |
| `d` | dpkg list          | All installed packages (paged)                                       |
| `u` | updatedb           | Refresh the locate database                                          |
| `n` | needrestart        | Which services need restart after libs/kernel were upgraded          |
| `t` | unattended dry-run | Verify what unattended-upgrades would install (no changes)           |
| `l` | apt-listchanges    | Show changelogs for queued upgrades                                  |
| `e` | debsums check      | Detect modified or missing files from installed `.deb` packages      |

### `[r]` Cron - `tools.d/09-cron/` · [docs](docs/tools/cron.md)

| Key | Tool                  | Description                                                          |
|-----|-----------------------|----------------------------------------------------------------------|
| `a` | All crontabs & timers | User crontabs, `/etc/cron.{d,hourly,daily,...}`, anacron, systemd timers |
| `e` | Edit / manage crontab | Edit, list or remove a user's crontab (interactive picker)           |
| `c` | Cron logs             | Last cron job executions from `journalctl` / syslog                  |

### `[f]` File managers - `tools.d/10-files/` · [docs](docs/tools/files.md)

| Key | Tool               | Description                                                       |
|-----|--------------------|-------------------------------------------------------------------|
| `y` | yazi★              | Modern Rust file manager with image preview & async I/O           |
| `m` | Midnight Commander | Two-pane orthodox file manager with built-in editor and shell     |
| `s` | superfile (spf)    | Modern Go TUI, multi-pane + previews + auto-fix-config            |
| `n` | nnn                | Tiny, blazing-fast vim-keys file manager                          |
| `r` | ranger             | Three-pane vim-keys file manager with previews (Python)           |
| `l` | lf                 | Ranger-like file manager in Go (single binary, fast)              |
| `b` | broot              | Tree-based fuzzy navigator with preview (Rust)                    |
| `x` | xplr               | Hackable, minimal, fast Rust file manager with Lua config         |

### `[h]` Hardening - `tools.d/11-hardening/` · [docs](docs/tools/hardening.md)

| Key | Tool               | Description                                                              |
|-----|--------------------|--------------------------------------------------------------------------|
| `a` | algif_aead         | Mitigate CVE-class kernel info-leak via AF_ALG / algif_aead              |
| `k` | kernel status      | Show running kernel, taint flags, mitigations summary                    |
| `c` | CVE quick-check    | Audit known-vulnerable versions of xz, openssh, polkit, sudo, cups       |
| `s` | sysctl hardening   | Audit/apply kernel hardening; userns/kexec locks only on explicit yes    |
| `i` | SUID/SGID audit    | Lists SUID/SGID binaries; flags those NOT shipped by a `dpkg` package    |
| `l` | listening services | Map TCP/UDP listeners to PID/binary - surface attack-surface             |

### `[b]` Backup & sync - `tools.d/12-backup/` · [docs](docs/tools/backup.md)

| Key | Tool             | Description                                                       |
|-----|------------------|-------------------------------------------------------------------|
| `r` | rsync helper★    | Mirror a dir with sane presets (home/etc/custom) + dry-run gate   |
| `s` | restic status    | Snapshots, repo stats, integrity check (read-only)                |
| `b` | restic backup    | Create an encrypted snapshot (interactive)                        |
| `c` | rclone remotes   | Configured remotes with type and a usage hint                     |
| `t` | tar.zst snapshot | Private zstd archive (xattrs, ACLs) in `/var/backups/bash3lper`   |

### `[a]` Audit & scan - `tools.d/13-audit/` · [docs](docs/tools/audit.md)

| Key | Tool                  | Description                                                            |
|-----|-----------------------|------------------------------------------------------------------------|
| `l` | lynis★                | Full Lynis security audit (read-only) - hardening index + suggestions  |
| `r` | rkhunter / chkrootkit | Scan for rootkits, backdoors and known local exploits                  |
| `s` | SSH server audit      | `sshd -T` effective config + ssh-audit recommendations                 |
| `u` | SUID / SGID scan      | List every setuid/setgid binary; flag those outside known-good list    |
| `o` | sudoers listing       | Who has sudo, with what rules, and where it's defined                  |

### `[y]` systemd - `tools.d/14-systemd/` · [docs](docs/tools/systemd.md)

| Key | Tool                  | Description                                                            |
|-----|-----------------------|------------------------------------------------------------------------|
| `f` | Failed units★         | systemd units currently in failed state                                |
| `l` | List services         | Running and enabled service units, side-by-side                        |
| `t` | List timers           | systemd timers - when each one fires next, what it triggers            |
| `b` | Boot blame            | `systemd-analyze` - what slowed the last boot down                     |
| `r` | Restart a service     | Pick a unit, retype to confirm, restart, show post-status              |

### `[t]` Text & Files - `tools.d/15-textfiles/` · [docs](docs/tools/textfiles.md)

The "modern Unix" pack. Each entry resolves both upstream names and
Debian-renamed binaries (`bat`/`batcat`, `fd`/`fdfind`).

| Key | Tool         | Description                                                       |
|-----|--------------|-------------------------------------------------------------------|
| `b` | bat★         | Pretty cat - syntax highlighting + git diff markers + line numbers|
| `e` | eza          | `ls` with icons, git status, tree mode, colored types             |
| `f` | fd           | Fast file finder, sane regex defaults, `.gitignore`-aware         |
| `r` | ripgrep (rg) | Recursive grep, faster, `.gitignore`-aware by default             |
| `z` | fzf files    | Pick a file with fuzzy search + bat preview                       |
| `o` | ouch         | Compress / extract any format (tar, zip, 7z, gz, zst…) one CLI    |
| `d` | dust         | Tree-shaped `du`, biggest first, no navigation needed             |

### `[H]` Help - `tools.d/16-help/` · [docs](docs/tools/help.md)

| Key | Tool          | Description                                                          |
|-----|---------------|----------------------------------------------------------------------|
| `c` | cheat★        | Curated + personal cheatsheets, searchable from the CLI              |
| `t` | tldr          | Community examples for any command (no scrolling 30 KB of `man`)     |
| `f` | fzf history   | Fuzzy-search your full `~/.bash_history`; copy or re-run             |

### `[B]` Benchmark - `tools.d/17-benchmark/` · [docs](docs/tools/benchmark.md)

| Key | Tool       | Description                                                              |
|-----|------------|--------------------------------------------------------------------------|
| `h` | hyperfine★ | Statistical benchmark of one or many commands                            |
| `s` | stress-ng  | CPU/IO/VM/disk stress test (4 canned profiles)                           |
| `f` | fio        | Read/write throughput + IOPS (4 profiles), in `/var/tmp`, never tmpfs    |
| `i` | iperf3     | Throughput TCP/UDP between two hosts (server + client interactive)       |

### `[A]` AI (LLM) - `tools.d/18-ai/` · [docs](docs/tools/ai.md)

| Key | Tool    | Description                                                                 |
|-----|---------|-----------------------------------------------------------------------------|
| `l` | llmfit★ | Which LLMs fit this machine: TUI, fit table, recommendations, one model     |

### `[3]` Bash3lper setup - `tools.d/98-setup/` · [docs](docs/tools/setup.md)

| Key | Tool                  | Description                                                          |
|-----|-----------------------|----------------------------------------------------------------------|
| `a` | Add to .bashrc        | Add `bashelper` alias and PATH entry to `~/.bashrc`                  |
| `r` | Remove from .bashrc   | Remove only the block *Add* wrote (with backup), your lines stay     |
| `f` | Fix Bash3lper perm.   | Reset ownership and `rwX` perms of the project tree                  |
| `e` | Enable image preview  | Patch ranger `rc.conf` (chafa/ueberzug/w3m, version-aware) + yazi    |
| `i` | Install modern Unix   | One-shot apt install of the modern toolkit + Debian symlinks         |

### `[M]` Misc - `tools.d/99-misc/` · [docs](docs/tools/misc.md)

| Key | Tool                | Description                                                          |
|-----|---------------------|----------------------------------------------------------------------|
| `t` | tty-clock           | Big ASCII clock                                                      |
| `f` | figlet              | ASCII-art text rendering with 460+ fonts (and optional lolcat)       |
| `l` | lolcat              | Rainbow-color any input. Pipe stdin through it for instant joy.      |
| `c` | chafa               | Render images, GIFs and videos as terminal art (sixel/kitty/ANSI)    |
| `i` | Image browser       | TUI gallery - fuzzy filename search with live chafa preview          |
| `r` | Translate (offline) | `argos-translate` - local neural translation, 100% offline           |
| `o` | rcconf live         | Hybrid rcconf (systemd + sysv) - toggle services in a `dialog` TUI   |
| `a` | About / Erreur32    | About the author + ANSI banners                                      |

★ = `best:yes` (recommended default of its category, shown bold + `*`)

---

## Repository layout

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
├── .githooks/pre-commit     # ShellChecks staged scripts, regenerates docs/tools/
│                            #   enable once: git config core.hooksPath .githooks
├── .githooks/shell-files    # lists the tracked shell scripts (hook + CI)
├── .github/workflows/       # CI: ShellCheck on every push and pull request
└── figlet-fonts/            # bundled figlet fonts (~430 .flf)
```

## Configuration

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

## Adding your own tool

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

## License & credits

Author: **Erreur32** - <https://echosystem.fr/erreur32>
Inspired by `grabsysinfo.sh` from Vivek Gite.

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
