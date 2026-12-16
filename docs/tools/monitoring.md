# Monitoring

[← Back to index](INDEX.md)

## htop

> Interactive process viewer (de-facto top replacement)

- **Status:** ✅ available
- **Requires:** `htop`
- **Tags:** cpu,memory,interactive,classic
- **Plugin:** `tools.d/02-monitoring/10-htop.sh`

**Documentation**

>   Interactive ncurses process viewer. Sortable, filterable, colored,
>   tree view, signal sending without typing PIDs.
> 
>   Keys:    F1 help   F2 setup   F3 search   F4 filter   F5 tree
>            F6 sort   F7/F8 nice  F9 kill   F10 quit
>            t       toggle tree
>            u       filter by user
>            H/K     hide user/kernel threads
>            /       incremental search
>   Quit:    q or F10

**Examples**

```bash
  htop
  htop -u www-data        # only processes of one user
  htop -p 1234,5678       # only specific PIDs
  htop -d 20              # update delay (tenths of a second)
```

---

## procs

> ps with columns aligned, colors, and per-PID extras

- **Status:** ❌ not installed (`cargo install procs  ||  https://github.com/dalance/procs/releases`)
- **Requires:** `procs`
- **Tags:** monitoring,ps,procs,processes
- **Plugin:** `tools.d/02-monitoring/15-procs.sh`

**Documentation**

>   Same niche as `ps`, with: colored columns, fixed alignment, /proc
>   extras (TCP/UDP ports, threads, docker), pager built in, fzf-style
>   search. Updates the column set per your config (~/.config/procs/).
> 
>   Useful flags:
>     -t, --tree                 tree view
>     -W, --watch SEC            live refresh
>     -i, --insensitive          case-insensitive search
>     --sortd KEY / --sorta KEY  sort desc / asc by column
>     --or QUERY                 add an OR filter

**Examples**

```bash
  procs
  procs nginx                  # filter by name
  procs -t                     # tree
  procs --sortd cpu | head     # heaviest CPU consumers
```

---

## btop

> Modern resource monitor (CPU/RAM/disk/net/proc) - C++ successor of bpytop

- **Status:** ✅ available
- **Requires:** `btop`
- **Tags:** cpu,memory,disk,network,interactive
- **Plugin:** `tools.d/02-monitoring/20-btop.sh`

**Documentation**

>   Full-screen TUI monitor with mouse support, themes and graphs. Same author
>   as bashtop and bpytop; this is the latest, fastest reimplementation in C++.
> 
>   Keys:    Esc  menu       q   quit       + -  tree depth
>            f    filter     t   tree       e    expand process
>            p    cpu sort   m   mem sort   o    options

**Examples**

```bash
  btop
  btop --utf-force        # force unicode glyphs
  btop -p 0               # load preset 0
  btop --debug            # write debug log to ~/.config/btop/btop.log
```

---

## bottom (btm)

> Modern top with widgets - CPU, RAM, net, disks, GPU, process tree

- **Status:** ❌ not installed (`apt install btm`)
- **Requires:** `btm`
- **Tags:** monitoring,top,bottom,btm,tui,dashboard
- **Plugin:** `tools.d/02-monitoring/22-btm.sh`

**Documentation**

>   Often called the "best top in 2026". Layout is widget-based and
>   keyboard-driven; you can swap, resize and customise via config.
> 
>   Default keybindings (in app):
>     q              quit
>     ?              help / cheatsheet
>     k / dd         kill selected process
>     /              search processes
>     %              toggle %CPU vs. raw
>     t              tree mode
>     Ctrl-R         reset graphs
>     <space>        freeze
> 
>   Useful flags:
>     -b, --basic            no graphs, table-only mode
>     -t, --tree             start in tree mode
>     -p, --process          process widget at start
>     --battery              add a battery widget
>     -g                     group processes by name

**Examples**

```bash
  btm
  btm -t                   # tree mode
  btm -b                   # text-only (no graphs)
  btm --rate 250           # 250 ms refresh
```

---

## lazydocker

> TUI for Docker - containers, images, volumes, logs, stats

- **Status:** ❌ not installed (`curl -Ls https://raw.githubusercontent.com/jesseduffield/lazydocker/master/scripts/install_update_linux.sh | bash`)
- **Requires:** `lazydocker`
- **Tags:** monitoring,docker,containers,tui,lazydocker
- **Plugin:** `tools.d/02-monitoring/25-lazydocker.sh`

**Documentation**

>   Lazydocker (https://github.com/jesseduffield/lazydocker) is a TUI for
>   the Docker daemon. Side panels: containers / images / volumes /
>   networks / docker-compose; main panel switches between status, logs,
>   stats, env, top.
> 
>   Requires read access to the docker socket - run as root or as a user
>   in the `docker` group.
> 
>   Common keys:
>     ?            global help / cheatsheet
>     R            restart selected container
>     d            remove (containers/images/volumes/networks)
>     l / o        focus logs / config
>     S            shell into container
>     <Tab>        cycle main-panel views
>     /            search

**Examples**

```bash
  lazydocker
  docker ps                    # raw fallback
  docker stats                 # raw stats stream
  docker compose ps
```

---

## bpytop

> Python predecessor of btop (same UI, lighter dependency)

- **Status:** ❌ not installed (`apt install bpytop`)
- **Requires:** `bpytop`
- **Tags:** cpu,memory,disk,network,interactive,python
- **Plugin:** `tools.d/02-monitoring/30-bpytop.sh`

**Documentation**

>   Python rewrite of bashtop, by the same author as btop. Slightly slower
>   than C++ btop but doesn't need a recent libstdc++ - useful when btop is
>   not yet packaged on the target distro.
> 
>   Keys: same as btop (Esc menu · q quit · f filter · p/m sort by cpu/mem).

**Examples**

```bash
  bpytop
  bpytop --debug                # write debug log to ~/.config/bpytop/error.log
  bpytop --low-color            # for 256-color limited terminals
```

---

## Glances

> Cross-platform Python monitor (CPU/mem/disk/net/sensors/docker)

- **Status:** ❌ not installed (`apt install glances`)
- **Requires:** `glances`
- **Tags:** cpu,memory,network,disk,sensors,interactive,web
- **Plugin:** `tools.d/02-monitoring/40-glances.sh`

**Documentation**

>   Single tool aggregating most monitoring info. Can also expose a web
>   server or REST API for remote scraping.
> 
>   Keys:    1     toggle per-cpu view    2  toggle ip
>            d     toggle disk i/o        n  toggle network
>            s     toggle sensors         f  toggle filesystem
>            /     filter processes       q  quit

**Examples**

```bash
  glances
  glances -w                # web server on :61208
  glances -s -B 0.0.0.0     # server mode (listen for clients)
  glances -c HOST           # client mode, connect to a server
  glances --export csv --export-csv-file out.csv
```

---

## gtop

> Graphical (charts) terminal monitor (Node.js)

- **Status:** ❌ not installed (`npm install -g gtop`)
- **Requires:** `gtop`
- **Tags:** cpu,memory,disk,network,interactive,nodejs
- **Plugin:** `tools.d/02-monitoring/50-gtop.sh`

**Documentation**

>   Bar/line charts for CPU, memory, swap, network and disk in the terminal.
>   Distributed via npm.
> 
>   Keys:    p   sort by cpu    m   sort by mem    q   quit

**Examples**

```bash
  gtop
```

---

## vtop

> Activity Monitor for the terminal (Node.js)

- **Status:** ❌ not installed (`npm install -g vtop`)
- **Requires:** `vtop`
- **Tags:** cpu,memory,interactive,nodejs
- **Plugin:** `tools.d/02-monitoring/60-vtop.sh`

**Documentation**

>   Process list and CPU/memory graphs. Less actively maintained than btop
>   but keyboard-only navigation works well over SSH.
> 
>   Keys:    j/k arrow up/down   dd   kill highlighted process   q   quit

**Examples**

```bash
  vtop
  vtop --theme parallax
```

---

## s-tui

> Stress-Terminal UI - CPU temperature, frequency and power graphs

- **Status:** ❌ not installed (`apt install s-tui`)
- **Requires:** `s-tui`
- **Tags:** cpu,temperature,power,interactive,benchmark
- **Plugin:** `tools.d/02-monitoring/70-stui.sh`

**Documentation**

>   Live graphs of CPU frequency, utilization, temperature and power.
>   Built-in stress-test mode (requires `stress-ng` or `stress`).
> 
>   Modes:   Monitor (default) / Stress / FIRESTARTER (CPU power burner)

**Examples**

```bash
  s-tui
  s-tui --csv                       # log to .s-tui.csv
  s-tui --t_thresh 90               # high-temp alert threshold
```

---

## ttyload

> Color graph of system load averages over time

- **Status:** ❌ not installed (`apt install ttyload`)
- **Requires:** `ttyload`
- **Tags:** load,history,interactive
- **Plugin:** `tools.d/02-monitoring/80-ttyload.sh`

**Documentation**

>   Plots 1/5/15 min load averages as a moving graph. Press q to quit.

**Examples**

```bash
  ttyload
  ttyload -m                    # monochrome
```

---

## viddy

> Modern `watch` - live diff highlighting, time-machine playback

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** monitoring,watch,viddy,live,diff,time-machine
- **Plugin:** `tools.d/02-monitoring/90-viddy.sh`

**Documentation**

>   Drop-in replacement for `watch` with three killer features:
>     • diff highlighting - changed bytes light up red/green
>     • time-machine     - pause and scroll back through every past frame
>     • pty mode         - works with curses programs (top, htop, …)
> 
>   Project page: https://github.com/sachaos/viddy
> 
>   This launcher prompts for the command and refresh interval, then runs:
>     viddy -d -t -n <interval> <command>
> 
>   Useful viddy flags (when running directly):
>     -n, --interval SEC     refresh seconds (e.g. 0.5, 2, 30)
>     -d, --differences      highlight differences
>     -t, --no-title         drop title bar (more screen for the command)
>     -p, --pty              run command in a pty (curses apps)
>     -w, --unfold           don't wrap long lines
>     -b, --bell             beep when output changes
>     --no-shell             don't wrap command in `sh -c`
> 
>   Time-machine keys (during playback):
>     Space      pause / resume
>     Shift+J/K  step back / forward in history
>     R          toggle reverse playback
>     S          toggle suspend
>     /          search through history
>     q          quit

**Examples**

```bash
  viddy date
  viddy -d -n 0.5 'ss -tnH state established'
  viddy -d -t 'systemctl --no-pager status nginx'
  viddy -p -n 1 htop                          # pty mode for curses
Resolve the viddy binary: prefer bundled bin/viddy when arch matches,
fall back to whatever's on PATH, then point to the install hint.
```

---

## watch

> Run a command periodically, refresh the screen each tick (procps)

- **Status:** ✅ available
- **Requires:** `watch`
- **Tags:** monitoring,watch,refresh,periodic
- **Plugin:** `tools.d/02-monitoring/95-watch.sh`

**Documentation**

>   The classic. For diff highlighting + time-machine, prefer the [i] viddy
>   entry; `watch` is here for minimal environments where the tiniest
>   procps build is the only thing available.
> 
>   Useful flags:
>     -n SEC     refresh interval (default 2)
>     -d         highlight differences between ticks
>     -t         no header (more screen for the command)
>     -c         interpret ANSI color codes in the output
>     -p         precise interval (account for command runtime)
>     -x         no shell wrapping (skip `sh -c`)

**Examples**

```bash
  watch -n 1 'ss -tnH state established | wc -l'
  watch -d 'systemctl --no-pager status nginx'
  watch -c 'ls --color=always /var/log'
```

---

