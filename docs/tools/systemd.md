# Systemd

[← Back to index](INDEX.md)

## Failed units

> systemd units currently in failed state

- **Install:** `(systemd)`
- **Requires:** `systemctl`
- **Tags:** systemd,services,health
- **Plugin:** `tools.d/14-systemd/05-failed-units.sh`

**Documentation**

>   First thing to check after a reboot or strange behaviour.

**Examples**

```bash
  systemctl --failed
  systemctl status NAME
  systemctl list-units --type=service --state=running
  journalctl -u NAME --since today
```

---

## List services

> Running and enabled service units, side-by-side

- **Install:** `(systemd)`
- **Requires:** `systemctl`
- **Tags:** systemd,services,units,list
- **Plugin:** `tools.d/14-systemd/10-list-services.sh`

**Documentation**

>   Two reports:
>     • Running     - `systemctl list-units --type=service --state=running`
>     • Enabled     - `systemctl list-unit-files --type=service --state=enabled`
>   The intersection (enabled AND running) is your normal steady state.
>   An enabled service that's not running is worth investigating.

**Examples**

```bash
  systemctl list-units --type=service --state=running
  systemctl list-unit-files --type=service --state=enabled
  systemctl status NAME.service
  systemctl cat NAME.service                 # show unit file
```

---

## List timers

> systemd timers - when each one fires next, what it triggers

- **Install:** `(systemd)`
- **Requires:** `systemctl`
- **Tags:** systemd,timers,cron,scheduled
- **Plugin:** `tools.d/14-systemd/20-list-timers.sh`

**Documentation**

>   The systemd equivalent of `crontab -l`, system-wide. Shows each timer
>   unit, its next/last activation and the unit it activates.
>   `--all` includes inactive timers too.

**Examples**

```bash
  systemctl list-timers --all --no-pager
  systemctl status TIMER.timer
  systemctl cat TIMER.timer            # show schedule definition
  journalctl -u TIMER.service          # logs of the activated job
```

---

## Boot blame

> systemd-analyze - what slowed the last boot down

- **Install:** `(systemd)`
- **Requires:** `systemd-analyze`
- **Tags:** systemd,boot,performance,analyze
- **Plugin:** `tools.d/14-systemd/30-analyze-blame.sh`

**Documentation**

>   Three views:
>     • analyze        - total firmware/loader/kernel/userspace times
>     • blame          - per-unit activation time, slowest first
>     • critical-chain - sequential dependency chain that gated the boot

**Examples**

```bash
  systemd-analyze
  systemd-analyze blame                       # all units
  systemd-analyze critical-chain
  systemd-analyze plot > boot.svg             # visual timeline (run as root)
```

---

## Restart a service

> Pick a unit and restart it (with confirmation + post-status)

- **Install:** `(systemd)`
- **Requires:** `systemctl`
- **Tags:** systemd,services,restart,ops
- **Plugin:** `tools.d/14-systemd/40-restart-service.sh`

**Documentation**

>   Interactive restart that protects against typos:
>     1. autocompletes from the loaded units (with fzf if installed)
>     2. shows the unit's current state
>     3. RE-ASKS for the unit name to confirm - no double-tap "y" footgun
>     4. runs `systemctl restart NAME`
>     5. prints the resulting status
> 
>   Needs root (or polkit) for system units; user units work without sudo.

**Examples**

```bash
  systemctl restart NAME.service
  systemctl status NAME.service
  systemctl reload NAME.service          # graceful, when supported
  journalctl -u NAME.service -n 50 --no-pager
```

---

