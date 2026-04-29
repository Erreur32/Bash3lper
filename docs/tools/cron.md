# Cron

[← Back to index](INDEX.md)

## All user crontabs

> Crontab of every login user (UID >= 1000)

- **Status:** ✅ available
- **Requires:** `crontab`
- **Tags:** cron,scheduling,audit
- **Plugin:** `tools.d/09-cron/10-show-all.sh`

**Documentation**

>   Iterates through /etc/passwd and dumps each non-empty crontab. Skips
>   system accounts and nologin/false shells.

**Examples**

```bash
  crontab -l                    # current user
  crontab -u USER -l
  ls /etc/cron.d/               # drop-in jobs
  ls /etc/cron.{hourly,daily,weekly,monthly}/
  systemctl list-timers         # systemd alternative
```

---

