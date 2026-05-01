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

## btop

> Modern resource monitor (CPU/RAM/disk/net/proc) — C++ successor of bpytop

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

## bpytop

> Python predecessor of btop (same UI, lighter dependency)

- **Status:** ✅ available
- **Requires:** `bpytop`
- **Tags:** cpu,memory,disk,network,interactive,python
- **Plugin:** `tools.d/02-monitoring/30-bpytop.sh`

**Documentation**

>   Python rewrite of bashtop, by the same author as btop. Slightly slower
>   than C++ btop but doesn't need a recent libstdc++ — useful when btop is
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

- **Status:** ✅ available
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

- **Status:** ✅ available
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

> Stress-Terminal UI — CPU temperature, frequency and power graphs

- **Status:** ✅ available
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

- **Status:** ✅ available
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

