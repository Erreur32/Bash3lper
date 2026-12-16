# Audit & scan

[← Back to index](INDEX.md)

## lynis audit system

> Full Lynis security audit (read-only)

- **Status:** ❌ not installed (`apt install lynis`)
- **Requires:** `lynis`
- **Tags:** audit,security,scan,hardening,lynis
- **Plugin:** `tools.d/13-audit/10-lynis.sh`

**Documentation**

>   Runs the Lynis system audit: ~300 checks across boot loader, kernel,
>   authentication, networking, scheduled tasks, file permissions, malware
>   indicators, etc. Produces an actionable list of warnings + suggestions
>   plus a hardening index score (0-100).
> 
>   This entry runs `--quick` (no interactive pause). For a deeper run:
>     sudo lynis audit system --pentest          # extra remote-host probes
>     sudo lynis audit system --quiet --report-file /tmp/lynis.dat
> 
>   Logs and full report:
>     /var/log/lynis.log
>     /var/log/lynis-report.dat

**Examples**

```bash
  lynis audit system
  lynis show details TEST-ID
  lynis show suggestions
  lynis update info
```

---

## rkhunter / chkrootkit

> Scan for rootkits, backdoors and known local exploits

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** audit,rootkit,malware,scan,intrusion
- **Plugin:** `tools.d/13-audit/20-rkhunter.sh`

**Documentation**

>   Two complementary scanners:
>     • rkhunter   - file/dir signatures, known rootkit hashes, suspicious
>                    network ports, hidden processes, tampered binaries
>     • chkrootkit - heuristics-based, faster, less noisy, fewer false +
> 
>   This entry runs whichever is installed (rkhunter first; chkrootkit as
>   a secondary scan if you want both). For rkhunter, refresh the
>   signature DB occasionally:
>     sudo rkhunter --update
>     sudo rkhunter --propupd     # baseline known-good after a clean install

**Examples**

```bash
  rkhunter --check --skip-keypress --report-warnings-only
  chkrootkit -q
  sudo rkhunter --propupd
```

---

## SSH server audit

> sshd_config effective settings + ssh-audit recommendations

- **Status:** ❌ not installed (`apt install openssh-server ssh-audit`)
- **Requires:** `sshd ssh-audit`
- **Tags:** audit,ssh,sshd,hardening,security
- **Plugin:** `tools.d/13-audit/30-ssh-audit.sh`

**Documentation**

>   Two complementary views:
>     1. `sshd -T` dumps the *effective* sshd config (after Match blocks),
>        so you see what's really applied - not just what's in the file.
>        We highlight the most security-relevant directives.
>     2. `ssh-audit localhost` scans key exchanges, ciphers, MACs, host
>        keys and rates every algorithm (recommended / weak / deprecated).
>        Falls back gracefully if ssh-audit is not installed.

**Examples**

```bash
  sshd -T | grep -Ei 'permitroot|passwordauth|x11|maxauth|protocol'
  sudo sshd -T -C user=alice,host=h,addr=1.2.3.4   # simulate a Match
  ssh-audit -p 22 localhost
  sudo sshd -t                                     # config syntax check
```

---

## SUID / SGID scan

> List every setuid / setgid binary, flag the unusual ones

- **Status:** ✅ available
- **Requires:** `find`
- **Tags:** audit,suid,sgid,permissions,intrusion
- **Plugin:** `tools.d/13-audit/40-suid-scan.sh`

**Documentation**

>   Walks every local filesystem (-xdev) for files with the SUID or SGID
>   bit set, then compares them against a list of well-known legitimate
>   ones (sudo, mount, ping, su, passwd, …). Anything outside that list
>   is flagged in red - those are the candidates worth investigating.
> 
>   What's "unusual" here is heuristic: a custom binary that legitimately
>   needs SUID will also be flagged. Use the listing as a starting point,
>   not a verdict.

**Examples**

```bash
  find / -xdev \( -perm -4000 -o -perm -2000 \) -type f -print 2>/dev/null
  ls -l $(find / -xdev -perm -4000 -type f 2>/dev/null)
  sudo getcap -r / 2>/dev/null   # also check Linux capabilities
```

---

## sudoers listing

> Who has sudo, with what rules, and where it's defined

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** audit,sudo,sudoers,permissions
- **Plugin:** `tools.d/13-audit/50-sudoers-list.sh`

**Documentation**

>   Three views combined:
>     1. members of the `sudo`/`wheel`/`admin` groups (getent)
>     2. files under /etc/sudoers.d/ + /etc/sudoers (root-readable)
>     3. for each user with login shell: `sudo -l -U <user>` showing the
>        effective rules (non-interactive, no auth prompt)
>   Run as root to see the full picture; otherwise group memberships are
>   listed but the per-file content is skipped.

**Examples**

```bash
  getent group sudo
  getent group wheel
  sudo -l -U alice              # what alice is allowed to run
  sudo visudo                   # safe edit (syntax-checks on save)
  sudo cat /etc/sudoers.d/*
```

---

