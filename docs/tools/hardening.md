# Hardening (CVE mitigations)

[← Back to index](INDEX.md)

## algif_aead (copy.fail)

> Mitigate CVE-class kernel info-leak via AF_ALG / algif_aead

- **Status:** ✅ available
- **Requires:** `-`
- **Tags:** security,kernel,cve,patch,af_alg,copyfail
- **Plugin:** `tools.d/11-hardening/10-algif-aead.sh`

**Documentation**

>   Reference: https://copy.fail/
> 
>   Issue
>     A 2017 in-place optimization in the kernel's algif_aead module
>     (AF_ALG socket family) can let cached pages end up in a writable
>     destination scatter-gather list - a kernel-memory disclosure path
>     reachable from any user able to open an AF_ALG socket.
> 
>   Fix order (recommended)
>     1) Update the kernel package on your distro to one that includes
>        upstream commit a664bf3d603d (reverts the 2017 in-place opt).
>        Most major distros now ship the patch.
>     2) Until the patched kernel is running, blacklist the module so
>        it can't be auto-loaded, and remove it from the running kernel.
> 
>   What this plugin does
>     Audit (default): only reports state - no changes.
>       - whether the module is loaded
>       - whether a blacklist file already exists
>       - any process currently holding an AF_ALG socket (lsof / ss)
>     Apply: writes /etc/modprobe.d/disable-algif.conf and rmmod the
>       module if loaded. Requires root. Action is logged.
>     Revert: removes the blacklist file (kernel must be patched first).
> 
>   What this DOES NOT break
>     dm-crypt/LUKS, kTLS, IPsec/XFRM, SSH, kernel keyrings, default
>     OpenSSL/GnuTLS/NSS builds - all use the in-kernel crypto API
>     directly and do NOT go through AF_ALG.
> 
>   What this MAY affect
>     Userspace explicitly using AF_ALG (e.g. OpenSSL with the `afalg`
>     engine enabled, some embedded crypto-offload paths, apps binding
>     aead/skcipher/hash sockets directly). Audit beforehand:
>       lsof 2>/dev/null | grep -i AF_ALG
>       ss -xa | grep -i alg
> 
>   Untrusted workloads (containers, sandboxes, CI runners)
>     Block AF_ALG socket creation via seccomp regardless of patch state
>     - an extra defence-in-depth layer.

**Examples**

```bash
  # audit only
  bash tools.d/11-hardening/10-algif-aead.sh audit
  # apply mitigation (needs root)
  sudo bash tools.d/11-hardening/10-algif-aead.sh apply
```

---

## kernel status

> Show running kernel, taint flags, mitigations summary

- **Status:** ✅ available
- **Requires:** `-`
- **Tags:** security,kernel,info,mitigations
- **Plugin:** `tools.d/11-hardening/20-kernel-status.sh`

**Documentation**

>   Quick read-only snapshot useful before/after applying CVE mitigations:
>     - running kernel (uname -r) and date of build
>     - /proc/sys/kernel/tainted (0 = clean)
>     - /sys/devices/system/cpu/vulnerabilities/* (Spectre/Meltdown/etc.)
>     - loaded modules count and any flagged "out-of-tree" (taint O)

**Examples**

```bash
  uname -a
  cat /sys/devices/system/cpu/vulnerabilities/*
```

---

## CVE quick-check

> Audit known-vulnerable versions of xz, openssh, polkit, sudo, cups

- **Status:** ❌ not installed (`apt install debsecan`)
- **Requires:** `debsecan`
- **Tags:** security,cve,audit,versions
- **Plugin:** `tools.d/11-hardening/30-cve-quickcheck.sh`

**Documentation**

>   Read-only check for a small set of high-impact CVEs whose mitigation is
>   "make sure the package is up-to-date". Compares installed versions to
>   the first FIXED upstream version. Yellow if unknown, red if vulnerable,
>   green if patched. Does NOT modify anything.
> 
>   Coverage:
>     - xz-utils  CVE-2024-3094  liblzma backdoor (5.6.0, 5.6.1)
>     - openssh   CVE-2024-6387  regreSSHion (fixed 9.8p1)
>     - polkit    CVE-2021-4034  PwnKit       (fixed 0.120)
>     - sudo      CVE-2025-32463 chroot LPE   (fixed 1.9.17p1)
>     - cups-browsed CVE-2024-47076 RCE class (mitigation: disable service
>                                              if not needed for printing)
> 
>   Uses dpkg-query for Debian/Ubuntu and falls back to running the binary
>   with --version where the package isn't installed via dpkg.
> 
>   CAVEAT: this is a COARSE upstream-version check. Debian/Ubuntu ship
>   backported fixes in `+debNuN` / `+ubuntuN` package suffixes that may
>   already be patched even when the upstream version is below the fix.
>   Use `debsecan` (Debian) or the distro security tracker for definitive
>   results. This plugin is meant to surface obvious laggards quickly.

**Examples**

```bash
  bash tools.d/11-hardening/30-cve-quickcheck.sh
Compare two version strings the way Debian does. Returns 0 if a < b.
```

---

## unattended-upgrades audit

> Check + tune Debian/Ubuntu auto-security-updates (50unattended-upgrades, 20auto-upgrades)

- **Status:** ✅ available
- **Requires:** `dpkg-query`
- **Tags:** security,apt,auto-update,hardening,debian
- **Plugin:** `tools.d/11-hardening/35-unattended-upgrades.sh`

**Documentation**

>   Two questions this answers:
>     1. Is unattended-upgrades installed and actually running?
>     2. Is its config sensible (security-only, mail on change, auto-reboot
>        window, third-party origins included if you use any)?
> 
>   Files audited:
>     /etc/apt/apt.conf.d/20auto-upgrades        - the timer toggle
>     /etc/apt/apt.conf.d/50unattended-upgrades  - the policy
>     systemd timer:  apt-daily.timer + apt-daily-upgrade.timer
> 
>   Recommended directives (tune to taste):
>     Origins-Pattern - keep Debian-Security; add third-party `origin=` lines
>                       only for vendors you trust (Docker, Tailscale, ...).
>     Mail / MailReport "on-change"  - notify only when something happened.
>     Remove-Unused-Dependencies "true"   - keep system clean.
>     Automatic-Reboot "true" + Automatic-Reboot-Time "HH:MM" - reboot when
>                       a kernel/libc upgrade requires it (off-hours).
>     SyslogEnable "true"   - audit trail in journalctl -u unattended-upgrades.
> 
>   This plugin is read-only. To install / reconfigure it offers the canonical
>   commands at the end.

**Examples**

```bash
  sudo apt install unattended-upgrades apt-listchanges
  sudo dpkg-reconfigure -plow unattended-upgrades
  sudo unattended-upgrade --dry-run --debug
  systemctl status apt-daily.timer apt-daily-upgrade.timer
```

---

## sysctl hardening

> Audit/apply kernel runtime hardening (kptr, dmesg, kexec, fs.protected, userns)

- **Status:** ✅ available
- **Requires:** `-`
- **Tags:** security,sysctl,kernel,hardening,lpe
- **Plugin:** `tools.d/11-hardening/40-sysctl-hardening.sh`

**Documentation**

>   Audits a curated set of sysctl knobs that mitigate broad classes of
>   local privilege-escalation kernel bugs (e.g. CVE-2024-1086 nf_tables
>   needed unprivileged user namespaces - disabling them blunts that
>   class entirely). Read-only by default.
> 
>   Knobs audited:
>     kernel.kptr_restrict              hide kernel pointers from /proc
>     kernel.dmesg_restrict             non-root cannot read dmesg
>     kernel.kexec_load_disabled        block runtime kexec (post-boot)
>     kernel.unprivileged_bpf_disabled  unprivileged eBPF off
>     kernel.unprivileged_userns_clone  unpriv user namespaces (Debian)
>     fs.protected_symlinks             classic /tmp symlink races
>     fs.protected_hardlinks            hardlink-based privesc
>     fs.protected_fifos                /tmp FIFO race
>     fs.protected_regular              /tmp regular-file race
> 
>   Apply: writes /etc/sysctl.d/99-bash3lper-hardening.conf and runs
>         `sysctl --system`. Reversible by deleting that file.
>         Asks for confirmation. Two knobs break things and are only
>         written when you say yes to each one (default no):
>           unprivileged_userns_clone=0  breaks rootless podman/docker,
>             flatpak/bubblewrap, the Chromium sandbox, PrivateUsers=
>           kexec_load_disabled=1        one-way lock until reboot,
>             breaks kdump and kexec reboots
>         CLI `apply` writes the safe knobs only; `apply-all` writes all.

**Examples**

```bash
  bash tools.d/11-hardening/40-sysctl-hardening.sh
  sudo bash tools.d/11-hardening/40-sysctl-hardening.sh apply      # safe knobs
  sudo bash tools.d/11-hardening/40-sysctl-hardening.sh apply-all  # + risky ones
```

---

## SUID/SGID audit

> List SUID/SGID binaries, flag those NOT shipped by a dpkg package

- **Status:** ✅ available
- **Requires:** `-`
- **Tags:** security,suid,audit,privesc
- **Plugin:** `tools.d/11-hardening/50-suid-audit.sh`

**Documentation**

>   Walks /usr /bin /sbin /opt /srv looking for files with the SUID or SGID
>   bit set. Cross-checks each path against `dpkg -S` - anything not
>   tracked by a Debian package is flagged in red (likely candidates for
>   review: hand-rolled installers, leftovers from build-from-source,
>   suspicious binaries).
> 
>   Read-only. Skips /proc /sys /dev /run /tmp /var/lib/docker* by default.

**Examples**

```bash
  bash tools.d/11-hardening/50-suid-audit.sh
```

---

## listening services

> Map TCP/UDP listeners to PID/binary - surface attack-surface

- **Status:** ✅ available
- **Requires:** `ss`
- **Tags:** security,network,audit,exposure
- **Plugin:** `tools.d/11-hardening/60-listening.sh`

**Documentation**

>   Lists every TCP/UDP socket in LISTEN state with its owning PID and the
>   path of the executable. Useful to spot:
>     - daemons bound to 0.0.0.0 that should be on 127.0.0.1
>     - unexpected listeners (forgotten test servers, malware C2)
>     - cups-browsed on UDP/631 (CVE-2024-47076 class)
> 
>   Anything bound to 0.0.0.0 / :: is highlighted as "public".
>   Read-only. Needs root (or CAP_NET_ADMIN) to see PIDs of foreign procs.

**Examples**

```bash
  sudo bash tools.d/11-hardening/60-listening.sh
  ss -ltnp
  ss -lunp
```

---

