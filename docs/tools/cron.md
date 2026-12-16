# Cron

[← Back to index](INDEX.md)

## All crontabs & timers

> User crontabs, /etc/cron.{d,hourly,daily,...}, anacron, systemd timers

- **Install:** `apt install cron`
- **Requires:** `crontab`
- **Tags:** cron,scheduling,timers,audit,systemd
- **Plugin:** `tools.d/09-cron/10-show-all.sh`

**Documentation**

>   Grouped report - every scheduled job source on the box:
>     • User crontabs    - every login user (UID ≥ 1000) with a non-empty
>                          crontab; root crontab too if present
>     • System crontab   - /etc/crontab
>     • Drop-ins         - /etc/cron.d/*
>     • Periodic dirs    - /etc/cron.{hourly,daily,weekly,monthly}/
>     • Anacron          - /etc/anacrontab (if installed)
>     • systemd timers   - `systemctl list-timers --all`
>     • Service status   - cron.service / atd.service active state
> 
>   Comments and env lines are dimmed so real schedules pop. Honors NO_COLOR=1.

**Examples**

```bash
  crontab -l
  crontab -u USER -l
  ls /etc/cron.d/
  systemctl list-timers --all
  cat /etc/anacrontab
  journalctl -u cron --since today
```

---

## Edit / manage crontab

> Edit, list or remove a user's crontab (interactive picker)

- **Install:** `apt install cron`
- **Requires:** `crontab`
- **Tags:** cron,scheduling,edit,interactive
- **Plugin:** `tools.d/09-cron/20-edit.sh`

**Documentation**

>   Interactive front-end for `crontab`:
>     1) edit          → crontab -u <user> -e   (uses $EDITOR, default vi)
>     2) list          → crontab -u <user> -l
>     3) remove (-r)   → asks for confirmation, private backup in ~/.bash3lper/
>   Lists candidate users (root + UID ≥ 1000 with a real shell).

**Examples**

```bash
  crontab -e                    # current user
  crontab -u alice -e
  crontab -u alice -l
  crontab -u alice -r           # remove (DESTRUCTIVE)
```

---

## Cron logs

> Last cron job executions from journalctl / syslog

- **Install:** `apt install systemd`
- **Requires:** `journalctl`
- **Tags:** cron,logs,journal,audit,debug
- **Plugin:** `tools.d/09-cron/30-logs.sh`

**Documentation**

>   Pulls the last cron-related entries:
>     • journalctl -u cron --since '1 day ago' (preferred)
>     • fallback to /var/log/syslog or /var/log/cron.log
>   Job invocations (CMD ...) are highlighted in green; errors red; auth dim.

**Examples**

```bash
  journalctl -u cron --since today
  journalctl -u cron -f                 # follow live
  grep CRON /var/log/syslog | tail -50
  grep CRON /var/log/syslog | grep -v '^.*\(CMD\|session\)'
```

---

