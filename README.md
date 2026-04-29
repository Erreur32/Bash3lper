# Bash3lper

```
 ______               __     ______ __
|   __ \.---.-.-----.|  |--.|__    |  |.-----.-----.----.
|   __ <|  _  |__ --||     ||__    |  ||  _  |  -__|   _|
|______/|___._|_____||__|__||______|__||   __|_____|__|
                                       |__|
```

Linux server toolbox — a single-key TUI that wraps the system and monitoring
commands you actually use, with on-demand install for anything missing.

Version is read from the [`VERSION`](VERSION) file (single source of truth).

## Install / run

```bash
git clone https://git.echosystem.fr/Erreur32/Bash3lper.git
cd Bash3lper
chmod +x bash3lper Bash3lper.sh Bash3lper-dial.sh
sudo ./bash3lper
```

Optional: add a `bash3lper` alias and `PATH` entry to your shell with the
in-app **Misc → Add to .bashrc** action (or run the plugin directly:
`bash tools.d/99-misc/30-bashrc-add.sh`).

### Entry points

| Command                 | Description                                         |
|-------------------------|-----------------------------------------------------|
| `./bash3lper`           | New plugin-based TUI (default)                      |
| `./bash3lper --legacy`  | Legacy text menu (`Bash3lper.sh`)                   |
| `./bash3lper --dial`    | `dialog`/`whiptail` front-end (`Bash3lper-dial.sh`) |
| `./bash3lper docs`      | (Re)generate Markdown docs in `docs/tools/`         |
| `./bash3lper --version` | Print current version                               |

## What it looks like

```
         ____            _     ____  _
        |  _ \          | |   |___ \| |
        | |_) | __ _ ___| |__   __) | |_ __   ___ _ __
        |  _ < / _` / __| '_ \ |__ <| | '_ \ / _ \ '__|
        | |_) | (_| \__ \ | | |___) | | |_) |  __/ |
        |____/ \__,_|___/_| |_|____/|_| .__/ \___|_|
                                      | |
                                      |_|

  Bash3lper 2.3.0

  M A I N - M E N U

  Categories
  > [s]  System
    [m]  Monitoring
    [n]  Network
    [e]  Network diag
    [k]  Disk
    [l]  Logs
    [c]  Security
    [p]  Packages
    [r]  Cron
    [f]  File managers
    [M]  Misc

  [Up/Dn] navigate  [Enter] select  [letter] hotkey
  [/] search  [d] dialog  [+] install  [i] info  [?] help  [q] quit
  [ROOT] 2026-04-29 18:16:58

  >
```

## Global hotkeys (main menu)

| Key             | Action                                  |
|-----------------|-----------------------------------------|
| `↑/↓`           | Navigate categories                     |
| `Enter` / `→`   | Open selected category                  |
| `←` / `Esc` / `q` | Back / quit                           |
| `/`             | Search across all tools                 |
| `+`             | Install all missing tools (interactive) |
| `d`             | Switch to `dialog` front-end            |
| `i`             | About / info screen                     |
| `?`             | Help                                    |

## Categories — main menu

Hotkeys are computed deterministically and shown in `[ ]`.

| Key | Category      | Tools | Theme                                    |
|-----|---------------|------:|------------------------------------------|
| `s` | System        | 7     | OS, kernel, host, memory, sessions       |
| `m` | Monitoring    | 7     | Interactive process / resource viewers   |
| `n` | Network       | 8     | Bandwidth & live traffic monitors        |
| `e` | Network diag  | 8     | Sockets, DNS, traceroute, packet capture |
| `k` | Disk          | 5     | Disk usage, mounted FS, open files       |
| `l` | Logs          | 7     | journalctl, dmesg, log navigators        |
| `c` | Security      | 6     | fail2ban, ufw, login history             |
| `p` | Packages      | 5     | apt, dpkg, locate                        |
| `r` | Cron          | 1     | Crontab inspection                       |
| `f` | File managers | 6     | mc, nnn, ranger, lf, yazi, broot         |
| `M` | Misc          | 6     | clock, perms, .bashrc, figlet, lolcat    |

> Hotkey is the first free letter of the label, lowercase first then
> uppercase — that's why `Misc` lands on uppercase `M` (lowercase `m`,
> `i`, `s`, `c` are all already taken by other entries or reserved keys).

> 📚 **[docs/tools/INDEX.md](docs/tools/INDEX.md)** — auto-generated catalog of every tool with full descriptions, tags, and examples (run `./bash3lper docs` to refresh).

## Tools by category

Each tool has a single-key hotkey (in `[ ]`) inside its category menu.
Source lives in [`tools.d/<NN>-<category>/`](tools.d/) — drop a new
`*.sh` file there with the metadata header and it shows up automatically.

> 📚 Full per-tool documentation (auto-generated): **[docs/tools/INDEX.md](docs/tools/INDEX.md)**
> Regenerate with `./bash3lper docs`.

### `[s]` System — `tools.d/01-system/`

📖 Full docs: **[docs/tools/system.md](docs/tools/system.md)**

| Key | Tool             | Description                                                       |
|-----|------------------|-------------------------------------------------------------------|
| `o` | OS info          | Kernel, distro release, hardware platform                         |
| `u` | Uptime           | Boot time, load averages, logged-in users                         |
| `h` | Hostname & DNS   | Local name, FQDN, IPs, DNS servers                                |
| `m` | Memory info      | Free/used/cached RAM, swap, top memory consumers                  |
| `w` | Who is online    | Currently logged-in users (TTY, login time, source)               |
| `l` | Last logins      | Recent login history from `/var/log/wtmp`                         |
| `n` | Monitor32 -a     | Bash3lper consolidated dashboard (system + net + disk + services) |

### `[m]` Monitoring — `tools.d/02-monitoring/`

📖 Full docs: **[docs/tools/monitoring.md](docs/tools/monitoring.md)**

| Key | Tool    | Description                                                              |
|-----|---------|--------------------------------------------------------------------------|
| `h` | htop    | Interactive process viewer (de-facto `top` replacement)                  |
| `b` | btop    | Modern resource monitor (CPU/RAM/disk/net/proc) — C++ successor of bpytop |
| `p` | bpytop  | Python predecessor of btop (same UI, lighter dependency)                 |
| `g` | Glances | Cross-platform Python monitor (CPU/mem/disk/net/sensors/docker)          |
| `t` | gtop    | Graphical (charts) terminal monitor (Node.js)                            |
| `v` | vtop    | Activity Monitor for the terminal (Node.js)                              |
| `s` | s-tui   | Stress-Terminal UI — CPU temperature, frequency and power graphs         |

### `[n]` Network — `tools.d/03-network/`

📖 Full docs: **[docs/tools/network.md](docs/tools/network.md)**

| Key | Tool        | Description                                         |
|-----|-------------|-----------------------------------------------------|
| `n` | nload       | Real-time bandwidth graph per interface             |
| `i` | iftop       | Bandwidth usage per host pair, like top for traffic |
| `e` | nethogs     | Bandwidth grouped by **process** (not host)         |
| `b` | bmon        | Per-interface bandwidth monitor with detailed stats |
| `v` | vnstat      | Long-term traffic accounting (hourly/daily/monthly) |
| `s` | speedometer | Animated progress bars for tx/rx                    |
| `t` | netwatch    | Real-time per-host throughput (from `netdiag`)      |
| `y` | ttyload     | Color graph of system load averages over time       |

### `[e]` Network diag — `tools.d/04-netdiag/`

📖 Full docs: **[docs/tools/netdiag.md](docs/tools/netdiag.md)**

| Key | Tool                | Description                                           |
|-----|---------------------|-------------------------------------------------------|
| `s` | ss listening        | Listening TCP/UDP sockets with PID (modern `netstat`) |
| `m` | mtr                 | Continuous traceroute + ping per hop                  |
| `d` | dig                 | DNS lookup tool (BIND utilities)                      |
| `t` | traceroute          | Trace network path to a host                          |
| `n` | nmap localhost      | Quick port scan of the local machine                  |
| `c` | tcpdump 50 packets  | Capture and decode 50 packets on the active interface |
| `p` | ping                | Send 4 ICMP echo requests                             |
| `u` | curl -I (HTTP head) | Fetch HTTP headers only                               |

### `[k]` Disk — `tools.d/05-disk/`

📖 Full docs: **[docs/tools/disk.md](docs/tools/disk.md)**

| Key | Tool                  | Description                                    |
|-----|-----------------------|------------------------------------------------|
| `n` | ncdu                  | Interactive disk usage analyzer (ncurses `du`) |
| `d` | duf                   | Pretty `df` replacement, colored, grouped      |
| `f` | df -hT                | Mounted filesystems with type and free space   |
| `b` | Big files in /var/log | Top 10 largest files under `/var/log`          |
| `l` | lsof open files       | List open files (and sockets) — paged          |

### `[l]` Logs — `tools.d/06-logs/`

📖 Full docs: **[docs/tools/logs.md](docs/tools/logs.md)**

| Key | Tool              | Description                                           |
|-----|-------------------|-------------------------------------------------------|
| `j` | journalctl -xe    | Recent system logs with explanations                  |
| `o` | journalctl -f     | Follow systemd journal live (Ctrl-C to stop)          |
| `u` | journalctl errors | Errors and worse since boot                           |
| `d` | dmesg -T          | Kernel ring buffer with human timestamps              |
| `m` | multitail         | Tail multiple files in split panes with coloring      |
| `l` | lnav              | Log navigator with syntax-aware queries (SQL on logs) |
| `t` | tail -f syslog    | Plain `tail -f /var/log/syslog`                       |

### `[c]` Security — `tools.d/07-security/`

📖 Full docs: **[docs/tools/security.md](docs/tools/security.md)**

| Key | Tool            | Description                                   |
|-----|-----------------|-----------------------------------------------|
| `f` | fail2ban status | List active jails and banned IPs              |
| `u` | ufw status      | Uncomplicated firewall status (verbose)       |
| `a` | Failed services | systemd units in failed state                 |
| `l` | Last logins     | `last -F` (recent successful logins)          |
| `i` | Failed logins   | `lastb -F` (failed login attempts, root only) |
| `w` | w               | Active sessions and what each user is running |

### `[p]` Packages — `tools.d/08-packages/`

📖 Full docs: **[docs/tools/packages.md](docs/tools/packages.md)**

| Key | Tool               | Description                                                          |
|-----|--------------------|----------------------------------------------------------------------|
| `a` | apt update         | Refresh package lists and show upgradable packages                   |
| `p` | apt upgrade        | Upgrade all packages, prune leftovers                                |
| `i` | Install essentials | Curated install groups (monitoring, network, build, utils, security) |
| `d` | dpkg list          | All installed packages (paged)                                       |
| `u` | updatedb           | Refresh the locate database                                          |

### `[r]` Cron — `tools.d/09-cron/`

📖 Full docs: **[docs/tools/cron.md](docs/tools/cron.md)**

| Key | Tool              | Description                              |
|-----|-------------------|------------------------------------------|
| `a` | All user crontabs | Crontab of every login user (UID ≥ 1000) |

### `[f]` File managers — `tools.d/10-files/`

📖 Full docs: **[docs/tools/files.md](docs/tools/files.md)**

| Key | Tool               | Description                                                   |
|-----|--------------------|---------------------------------------------------------------|
| `m` | Midnight Commander | Two-pane orthodox file manager with built-in editor and shell |
| `n` | nnn                | Tiny, blazing-fast vim-keys file manager                      |
| `r` | ranger             | Three-pane vim-keys file manager with previews (Python)       |
| `l` | lf                 | Ranger-like file manager in Go (single binary, fast)          |
| `y` | yazi               | Modern Rust file manager with image preview & async I/O       |
| `b` | broot              | Tree-based fuzzy navigator with preview (Rust)                |

### `[M]` Misc — `tools.d/99-misc/`

📖 Full docs: **[docs/tools/misc.md](docs/tools/misc.md)**

| Key | Tool                | Description                                                    |
|-----|---------------------|----------------------------------------------------------------|
| `t` | tty-clock           | Big ASCII clock                                                |
| `f` | Fix Bash3lper perm. | Reset ownership and `rwX` perms of the project tree            |
| `a` | Add to .bashrc      | Add `bash3lper` alias and PATH entry to `~/.bashrc`            |
| `r` | Remove from .bashrc | Strip `bash3lper`-related lines from `~/.bashrc` (with backup) |
| `i` | figlet              | ASCII-art text rendering with 460+ fonts (and optional lolcat) |
| `l` | lolcat              | Rainbow-color any input. Pipe stdin through it for instant joy.|

## Repository layout

```
.
├── bash3lper                # main entry point (sources lib/, runs the TUI)
├── Bash3lper.sh             # legacy text menu
├── Bash3lper-dial.sh        # dialog/whiptail front-end
├── VERSION                  # version source of truth
├── header                   # shared colors + version banner (legacy)
├── install-script-git.sh    # bulk-clone a list of security tools
├── lib/
│   ├── version.sh           # reads VERSION → exports BASH3LPER_VERSION
│   ├── system.sh            # is_root, has_cmd, detect_iface, log_action
│   ├── colors.sh            # tput color palette
│   ├── config.sh            # ~/.config/bash3lper/config loader
│   ├── ui.sh                # banners, prompts, key reader
│   ├── plugin.sh            # tools.d/ discovery & metadata parser
│   ├── menu.sh              # categories, tool list, search, install-missing
│   └── docs-gen.sh          # docs/tools/*.md generator
├── tools.d/                 # plugins, one .sh per tool, organized by NN-category
├── scripts/                 # legacy helpers still wired into Bash3lper.sh
├── docs/tools/              # auto-generated tool documentation
├── figlet-fonts/            # bundled figlet fonts (~430 .flf)
└── _orphans/                # quarantined scripts pending review (see _orphans/README.md)
```

## Configuration

Optional config at `~/.config/bash3lper/config` (auto-stubbed on first run).
All keys are optional — defaults are auto-detected.

```sh
# Force a specific network interface (default: first non-lo route)
BASH3LPER_IFACE=ens3

# Hosts pinged by Monitor32 / netwatch (default: 8.8.8.8 1.1.1.1)
BASH3LPER_PING_HOSTS="8.8.8.8 1.1.1.1"

# Skip the ASCII banner this run (also: ./bash3lper --no-banner)
BASH3LPER_NO_BANNER=1

# Where the action history is appended (default: ~/.bash3lper/history.log)
BASH3LPER_HISTORY_DIR=~/.bash3lper
```

## Adding your own tool

Drop a file in `tools.d/<NN>-<category>/<NN>-<name>.sh`:

```bash
#!/usr/bin/env bash
# title:    My tool
# desc:     One-line description shown in the menu
# requires: somecli                # space-separated commands
# install:  apt install somecli    # printed when missing
# cmd:      somecli --flag         # shown next to the title
# tags:     custom,demo
# doc: |
#   Free-form longer description used by `?` help and docs gen.

run() {
    somecli --flag
}
```

The hotkey is auto-assigned by `lib/menu.sh:_menu_pick_hotkey` (first free
lowercase letter of the title, then uppercase, then any free alphanumeric).

## License & credits

Author: **Erreur32** — <https://echosystem.fr/erreur32>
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
