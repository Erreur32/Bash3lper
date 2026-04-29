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
  ncdu /
  ncdu -x /                     # don't cross filesystem boundaries
  ncdu -o snapshot.ncdu /var    # snapshot mode
  ncdu -f snapshot.ncdu         # browse a snapshot
```

---

## duf

> Pretty `df` replacement, colored, grouped

- **Status:** ✅ available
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

> Top 10 largest files under /var/log

- **Status:** ✅ available
- **Requires:** `find`
- **Tags:** disk,logs,find
- **Plugin:** `tools.d/05-disk/40-bigfiles.sh`

**Documentation**

>   Quick triage of disk-eating logs. Adapt path or limit as needed.

**Examples**

```bash
  find /var/log -type f -printf '%s %p\n' | sort -nr | head -20
  du -ahx / 2>/dev/null | sort -rh | head -20    # whole rootfs top 20
  find / -size +100M -xdev 2>/dev/null           # any file > 100M
```

---

## lsof open files

> List open files (and sockets) — paged

- **Status:** ✅ available
- **Requires:** `lsof`
- **Tags:** disk,files,sockets,process,diag
- **Plugin:** `tools.d/05-disk/50-lsof.sh`

**Documentation**

>   Lists open files, sockets, pipes per process. Good for "who holds this
>   file/port" investigations.

**Examples**

```bash
  lsof | less                   # everything
  lsof -i :443                  # who listens on port 443
  lsof -p 1234                  # files held by PID
  lsof -u www-data              # by user
  lsof +D /var/log              # under a directory
  lsof -nP                      # no DNS, no port name resolution
```

---

