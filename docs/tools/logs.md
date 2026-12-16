# Logs

[← Back to index](INDEX.md)

## lnav

> Log navigator with syntax-aware queries (SQL on logs)

- **Status:** ❌ not installed (`apt install lnav`)
- **Requires:** `lnav`
- **Tags:** logs,interactive,sql,timeline
- **Plugin:** `tools.d/06-logs/05-lnav.sh`

**Documentation**

>   Auto-detects log formats and lets you query them with SQL. Handles
>   gzipped files, follows live, merges multiple files by timestamp.
> 
>   Keys: e/E error nav · w/W warning nav · /regex search · :command

**Examples**

```bash
  lnav                          # default: /var/log
  lnav /var/log/syslog /var/log/auth.log
  lnav -t                       # timestamp-merge stdin
  lnav -c ';SELECT * FROM syslog_log WHERE log_level="error"'
```

---

## journalctl -xe

> Recent system logs with explanations

- **Status:** ✅ available
- **Requires:** `journalctl`
- **Tags:** logs,systemd,journal
- **Plugin:** `tools.d/06-logs/10-journal-recent.sh`

**Documentation**

>   `journalctl -xe` jumps to the end of the journal and prepends "EXPLANATIONS"
>   for known errors. Use less-style navigation (q to quit).

**Examples**

```bash
  journalctl -xe
  journalctl -u sshd            # one unit
  journalctl --since "1 hour ago"
  journalctl --since today --until "2 hours ago"
  journalctl -k                 # kernel only
  journalctl _PID=1234
```

---

## journalctl -f

> Follow systemd journal live (Ctrl-C to stop)

- **Status:** ✅ available
- **Requires:** `journalctl`
- **Tags:** logs,systemd,journal,live
- **Plugin:** `tools.d/06-logs/20-journal-follow.sh`

**Documentation**

>   Live tail. Combine with -u to scope to a service.

**Examples**

```bash
  journalctl -f
  journalctl -fu nginx
  journalctl -f -p warning      # only warnings or worse
  journalctl -f --no-hostname
```

---

## journalctl errors

> Errors and worse since boot

- **Status:** ✅ available
- **Requires:** `journalctl`
- **Tags:** logs,systemd,journal,errors
- **Plugin:** `tools.d/06-logs/30-journal-errors.sh`

**Documentation**

>   Severity levels: 0 emerg, 1 alert, 2 crit, 3 err, 4 warning, 5 notice,
>   6 info, 7 debug.

**Examples**

```bash
  journalctl -p err -b          # err and worse since current boot
  journalctl -p warning -b
  journalctl --list-boots       # boot ids
  journalctl -b -1 -p err       # previous boot
```

---

## dmesg -T

> Kernel ring buffer with human timestamps

- **Status:** ✅ available
- **Requires:** `dmesg`
- **Tags:** logs,kernel,boot
- **Plugin:** `tools.d/06-logs/40-dmesg.sh`

**Documentation**

>   Kernel messages: hardware events, OOM, USB, disk errors. -T converts
>   timestamps to human-readable form.

**Examples**

```bash
  dmesg -T | less
  dmesg -w                      # follow live
  dmesg -T -l err,crit          # only errors
  dmesg -T --facility=daemon
```

---

## multitail

> Tail multiple files in split panes with coloring

- **Status:** ❌ not installed (`apt install multitail`)
- **Requires:** `multitail`
- **Tags:** logs,interactive,multi
- **Plugin:** `tools.d/06-logs/50-multitail.sh`

**Documentation**

>   Multiple log files at once with regex-based highlighting.

**Examples**

```bash
  multitail /var/log/syslog /var/log/auth.log
  multitail -i /var/log/syslog -i /var/log/auth.log
  multitail -CS apache /var/log/apache2/access.log
  multitail -e ERROR /var/log/syslog
Debian 12+ no longer installs rsyslog by default: syslog/auth.log may be
missing. Use the files that exist, else follow the journal in multitail.
```

---

## tail -f syslog

> Plain `tail -f /var/log/syslog`

- **Status:** ✅ available
- **Requires:** `tail`
- **Tags:** logs,live,classic
- **Plugin:** `tools.d/06-logs/70-tail-syslog.sh`

**Documentation**

>   The simplest live tail. Use journalctl -f on systemd-only setups where
>   /var/log/syslog isn't populated.

**Examples**

```bash
  tail -f /var/log/syslog
  tail -F /var/log/syslog       # also reopens on rotate
  tail -n 200 -f /var/log/syslog
  tail -f /var/log/{syslog,auth.log}
Debian 12+ no longer installs rsyslog by default: no /var/log/syslog.
Fall back to the journal so the tool still does what it says.
```

---

