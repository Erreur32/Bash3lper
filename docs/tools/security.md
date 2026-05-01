# Security

[← Back to index](INDEX.md)

## fail2ban status

> Active jails and banned IPs — grouped & colored

- **Status:** ✅ available
- **Requires:** `fail2ban-client`
- **Tags:** security,bans,ssh,intrusion
- **Plugin:** `tools.d/07-security/10-fail2ban.sh`

**Documentation**

>   Pretty grouped report:
>     • Service       — running state, jails configured
>     • Per jail      — failed (current/total), banned (current/total)
>     • Banned IPs    — listed inline; "(none)" when empty
>   Counts are colored: green = 0, yellow = some, red = many.
>   Honors NO_COLOR=1.

**Examples**

```bash
  fail2ban-client status                       # raw global summary
  fail2ban-client status sshd                  # raw one jail
  fail2ban-client set sshd unbanip 1.2.3.4
  fail2ban-client set sshd banip 1.2.3.4
  fail2ban-client reload
```

---

## ufw status

> Uncomplicated firewall status (verbose)

- **Status:** ❌ not installed (`apt install ufw`)
- **Requires:** `ufw`
- **Tags:** security,firewall,iptables
- **Plugin:** `tools.d/07-security/20-ufw.sh`

**Documentation**

>   ufw is a friendly front-end to nftables/iptables. Verbose output shows
>   default policies and per-rule counters.

**Examples**

```bash
  ufw status verbose
  ufw status numbered           # rule numbers, useful for `delete N`
  ufw allow 22/tcp
  ufw deny from 1.2.3.4
  ufw delete N
  ufw reload
```

---

## Failed services

> systemd units in failed state

- **Status:** ✅ available
- **Requires:** `systemctl`
- **Tags:** systemd,services,health
- **Plugin:** `tools.d/07-security/30-failed-services.sh`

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

## Last logins

> last -F (recent successful logins) — colored

- **Status:** ✅ available
- **Requires:** `last`
- **Tags:** security,users,audit
- **Plugin:** `tools.d/07-security/40-last-logins.sh`

**Documentation**

>   Shows /var/log/wtmp. Use lastlog for one-line-per-user summary.
>   This wrapper colors USER (cyan), TTY (dim), FROM/IP (yellow),
>   "still logged in" (green) and reboot/shutdown rows (orange).

**Examples**

```bash
  last -F | head -30
  last -p now                   # currently logged in
  last -p 2024-01-01            # who was logged in at that time
  lastlog                       # latest per user
```

---

## Failed logins

> lastb -F (failed login attempts, root only) — colored

- **Status:** ✅ available
- **Requires:** `lastb`
- **Tags:** security,users,audit,intrusion
- **Plugin:** `tools.d/07-security/50-failed-logins.sh`

**Documentation**

>   Reads /var/log/btmp; needs root. Pair with fail2ban for active defense.
>   Wrapper colors USER (cyan), TTY (dim), source IP/host (red — every line
>   here is a failed attempt). If you're not root, you'll see "Permission
>   denied" — re-run with sudo.

**Examples**

```bash
  lastb -F | head -30
  lastb -p now                  # currently failing
  lastb -i                      # show source IPs
  awk '{print $3}' <(lastb) | sort | uniq -c | sort -rn | head
```

---

## w

> Active sessions and what each user is running — colored

- **Status:** ✅ available
- **Requires:** `w`
- **Tags:** users,sessions,activity
- **Plugin:** `tools.d/07-security/60-w.sh`

**Documentation**

>   Combines `who` with the running command of each session and load avg.
>   Wrapper colors header (orange), USER (cyan), FROM/IP (yellow), WHAT (green).

**Examples**

```bash
  w
  w -h                          # no header (scriptable)
  w -i                          # show IP instead of hostname
  w USER                        # only one user
```

---

## Grant sudo (Bash3lper)

> Allow a non-root user to run bash3lper via sudo (add/del/list)

- **Status:** ✅ available
- **Requires:** `visudo`
- **Tags:** security,sudo,users,permissions,access
- **Plugin:** `tools.d/07-security/70-grant-sudo.sh`

**Documentation**

>   Wrapper around `scripts/bashelper_grant-sudo.sh`. Drops a strict
>   /etc/sudoers.d/bash3lper-<user> rule (validated with visudo -cf, perm
>   0440) so the named user can run only the bash3lper entry point with
>   sudo. NOPASSWD by default; use "--ask" to require a password.
> 
>   Use case: you logged in as `debian32`, did `sudo ./bash3lper`, sudo
>   refused with "user is not allowed to execute"  — run this as root once
>   to whitelist the user.
> 
>   Manage from the shell:
>     bashelper_grant-sudo.sh add <user>            # grant (NOPASSWD)
>     bashelper_grant-sudo.sh add <user> --ask      # grant (require pw)
>     bashelper_grant-sudo.sh del <user>            # revoke
>     bashelper_grant-sudo.sh list                  # list current grants
> 
>   The rule limits sudo to bash3lper ONLY — it does not give a general
>   sudo shell. Removing the file in /etc/sudoers.d/ revokes access.

**Examples**

```bash
  bashelper_grant-sudo.sh                         # interactive
  bashelper_grant-sudo.sh add alice               # NOPASSWD
  bashelper_grant-sudo.sh add bob --ask           # ask password
  bashelper_grant-sudo.sh list
  sudo -l -U alice                                # verify
```

---

