# Disk

[← Back to index](INDEX.md)

## ncdu

> Interactive disk usage analyzer (ncurses du)

- **Status:** ✅ available
- **Requires:** `ncdu`
- **Tags:** disk,usage,interactive,navigate
- **Plugin:** `tools.d/05-disk/10-ncdu.sh`

**Documentation**

>   ncurses TUI to navigate directories sorted by size. Lets you delete
>   in-place. Best tool to track down "where did my GB go?".
> 
>   Keys: ↑↓ navigate · Enter descend · → inside · ← back · d delete
>         n by name · s by size · g show graph · q quit

**Examples**

```bash
  ncdu -x /                     # default: don't cross filesystem boundaries
  ncdu /                        # include every mount (slow, noisy)
  ncdu -o snapshot.ncdu /var    # snapshot mode
  ncdu -f snapshot.ncdu         # browse a snapshot
```

---

## duf

> Pretty `df` replacement, colored, grouped

- **Status:** ❌ not installed (`apt install duf`)
- **Requires:** `duf`
- **Tags:** disk,filesystems,info
- **Plugin:** `tools.d/05-disk/20-duf.sh`

**Documentation**

>   Replaces `df -h` with a sorted, colored, grouped table that distinguishes
>   local/network/special filesystems.

**Examples**

```bash
  duf
  duf --only local              # exclude tmpfs/network
  duf --hide-mp /run            # hide some mountpoints
  duf --json                    # machine-readable
```

---

## df -hT

> Mounted filesystems with type and free space

- **Status:** ✅ available
- **Requires:** `df`
- **Tags:** disk,filesystems,info
- **Plugin:** `tools.d/05-disk/30-df.sh`

**Documentation**

>   Plain `df`; -h human-readable, -T show fs type, -i for inodes.

**Examples**

```bash
  df -hT
  df -i                         # inode usage
  df -hT --total                # add a sum row
  df --output=source,fstype,size,used,avail,pcent,target
```

---

## Big files in /var/log

> Top 10 largest files under /var/log - sized & colored

- **Status:** ✅ available
- **Requires:** `find`
- **Tags:** disk,logs,find
- **Plugin:** `tools.d/05-disk/40-bigfiles.sh`

**Documentation**

>   Quick triage of disk-eating logs. Sizes humanized (K/M/G), rows colored
>   by severity: green ≤100 MiB, yellow ≥100 MiB, red ≥1 GiB.
>   Honors NO_COLOR=1.

**Examples**

```bash
  find /var/log -type f -printf '%s %p\n' | sort -nr | head -20
```

---

## lsof open files

> List open files (and sockets) - human SIZE, colored, paged

- **Status:** ❌ not installed (`apt install lsof bat`)
- **Requires:** `lsof`
- **Tags:** disk,files,sockets,process,diag
- **Plugin:** `tools.d/05-disk/50-lsof.sh`

**Documentation**

>   Lists open files, sockets, pipes per process. Good for "who holds this
>   file/port" investigations.
> 
>   This wrapper runs `lsof -wnP` (no warnings, no DNS, no port-name lookup)
>   so it's faster and silent on permission errors. The SIZE/OFF column is
>   humanized (K/M/G), the rest re-aligned via `column -t`, and the output
>   is piped to `bat -l conf -p` for syntax-aware coloring (or `less -R`
>   when bat is missing).

**Examples**

```bash
  lsof -wnP 2>/dev/null | bat -l conf -p              # quiet + colored
  lsof -wnP -i :443                                   # who listens on 443
  lsof -wnP -p 1234                                   # files held by PID
  lsof -wnP -u www-data                               # by user
  lsof -wnP +D /var/log                               # under a directory
```

---

## progress

> Coreutils progress watcher - cp / mv / dd / tar / gzip etc.

- **Status:** ❌ not installed (`apt install progress`)
- **Requires:** `progress`
- **Tags:** disk,progress,cp,mv,dd,tar,monitor
- **Plugin:** `tools.d/05-disk/60-progress.sh`

**Documentation**

>   Watches active coreutils-style processes (cp, mv, dd, tar, cat, gzip,
>   bzip2, xz, partclone, rsync, ...) and prints their throughput + ETA
>   by reading /proc/PID/fd to figure out current offset and total size.
> 
>   Useful flags:
>     -w        wait mode - keep polling, redraw every cycle (live)
>     -m        monitor mode - exit when no tracked process is running
>     -W SEC    wait SEC then re-check (default 0.5)
>     -p PID    follow ONLY this PID
>     -c CMD    follow only matching commands (repeatable)
>     -q        quiet - just write a one-shot snapshot

**Examples**

```bash
  progress -w
  progress -w -c rsync               # rsync transfers only
  progress -w -c dd                  # follow that big dd
  progress -p 1234
```

---

