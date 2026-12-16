# Packages

[← Back to index](INDEX.md)

## apt update

> Refresh package lists and show upgradable packages

- **Install:** `(system)`
- **Requires:** `apt`
- **Tags:** packages,apt,update,debian
- **Plugin:** `tools.d/08-packages/10-apt-update.sh`

**Documentation**

>   Refreshes APT index; does NOT install anything. Pair with apt upgrade.

**Examples**

```bash
  apt update
  apt list --upgradable
  apt-cache policy NAME         # see candidate / available versions
```

---

## apt upgrade

> Upgrade all packages, prune leftovers

- **Install:** `(system)`
- **Requires:** `apt`
- **Tags:** packages,apt,upgrade,debian
- **Plugin:** `tools.d/08-packages/20-apt-upgrade.sh`

**Documentation**

>   Runs the full upgrade flow non-destructively in this order:
>   `apt update → upgrade → full-upgrade → autoremove → autoclean`.
>   Aborts on the first failure.

**Examples**

```bash
  apt update && apt -y upgrade
  apt -y full-upgrade           # may remove packages
  apt -y autoremove
  apt -y autoclean              # remove obsolete .debs from cache
  apt --simulate upgrade        # dry-run
```

---

## Install essentials

> Curated install groups (monitoring, network, build, utils, security)

- **Install:** `(system)`
- **Requires:** `apt`
- **Tags:** packages,apt,install,curated
- **Plugin:** `tools.d/08-packages/30-apt-essentials.sh`

**Documentation**

>   Runs the bundled `bashelper_apt-dependencies.sh` which prompts before
>   installing each curated group.

**Examples**

```bash
  bash scripts/bashelper_apt-dependencies.sh
```

---

## dpkg list

> All installed packages (paged)

- **Install:** `(system)`
- **Requires:** `dpkg-query`
- **Tags:** packages,dpkg,debian,inventory
- **Plugin:** `tools.d/08-packages/40-dpkg-list.sh`

**Documentation**

>   `dpkg -l` shows all packages; `dpkg-query -W` is more scriptable.

**Examples**

```bash
  dpkg -l | less
  dpkg-query -W -f='${binary:Package}\n'        # names only
  dpkg -L PACKAGE                                # files installed by pkg
  dpkg -S /path/to/file                          # package owning a file
  apt-mark showmanual                            # manually installed
```

---

## updatedb

> Refresh the locate database

- **Install:** `apt install plocate`
- **Requires:** `updatedb`
- **Tags:** packages,locate,index
- **Plugin:** `tools.d/08-packages/50-updatedb.sh`

**Documentation**

>   Builds the database used by `locate`. plocate's database is at
>   /var/lib/plocate/plocate.db.

**Examples**

```bash
  updatedb
  locate sshd_config
  locate -i README              # case-insensitive
  locate -c '*.conf'            # count matches
```

---

## needrestart

> Which services need restart after libs/kernel were upgraded

- **Install:** `apt install needrestart`
- **Requires:** `needrestart`
- **Tags:** packages,upgrade,restart,services,kernel
- **Plugin:** `tools.d/08-packages/60-needrestart.sh`

**Documentation**

>   Scans running processes against current shared libs and the running
>   kernel; reports anything still mapping a now-deleted file (i.e.
>   anything that was upgraded under it). Default mode here is `-r l`:
>     • -r l   list-only - never asks to restart, never restarts anything
>   Use this after `apt upgrade` to know what to bounce manually.

**Examples**

```bash
  needrestart -r l                      # list-only
  needrestart -r a                      # auto-restart safe units
  needrestart -k -r l                   # kernel check only (no services)
  needrestart -p                        # nagios-style one-line output
Plain `-r l` runs every check (services + kernel). Adding -k would limit it
to the kernel check only, and services needing a restart would never show.
```

---

## unattended dry-run

> Verify what unattended-upgrades would install (no changes)

- **Install:** `apt install unattended-upgrades`
- **Requires:** `unattended-upgrade`
- **Tags:** packages,security,upgrades,unattended,verify
- **Plugin:** `tools.d/08-packages/70-unattended-dryrun.sh`

**Documentation**

>   Pure read-only check: tells you which packages the unattended-upgrades
>   service would install on its next run, plus all blockers (held packages,
>   missing origins, blacklist matches). The `-d` flag adds debug output so
>   you can see every decision the picker made.
> 
>   Config files (in case you need to tune what's allowed):
>     /etc/apt/apt.conf.d/50unattended-upgrades
>     /etc/apt/apt.conf.d/20auto-upgrades

**Examples**

```bash
  unattended-upgrade --dry-run -d
  unattended-upgrade --dry-run -d 2>&1 | grep -E 'package|origin|kept'
  sudo journalctl -u unattended-upgrades -n 100 --no-pager
```

---

## apt-listchanges

> Show changelogs for queued upgrades before you apt upgrade

- **Install:** `apt install apt-listchanges`
- **Requires:** `apt-listchanges`
- **Tags:** packages,upgrade,changelog,review
- **Plugin:** `tools.d/08-packages/80-apt-listchanges.sh`

**Documentation**

>   Reads the package list that `apt upgrade` would install and prints
>   their NEWS.Debian + changelog entries since the currently installed
>   version. Lets you spot ABI breaks, behaviour changes or post-install
>   actions before pulling the trigger.
> 
>   Two modes:
>     • Manual review - what this entry runs, against the cached package list
>     • Automatic    - once enabled in /etc/apt/listchanges.conf, apt itself
>                      will pause to show you the changelog at upgrade time

**Examples**

```bash
  apt-listchanges --apt --frontend=text
  apt-listchanges --since=1week ALL                 # broader window
  sudo dpkg-reconfigure apt-listchanges             # tweak config
  sudo apt-listchanges --frontend=pager /var/cache/apt/archives/*.deb
```

---

## debsums check

> Detect modified or missing files from installed .deb packages

- **Install:** `apt install debsums`
- **Requires:** `debsums`
- **Tags:** packages,integrity,security,audit,debsums
- **Plugin:** `tools.d/08-packages/90-debsums.sh`

**Documentation**

>   Compares every file shipped by an installed package against its
>   recorded md5sum. Useful to spot:
>     • config files that drifted from the package default
>     • files modified outside dpkg (manual edits, intrusion)
>     • packages that ship without checksums (--all-missing)
> 
>   `-c` prints only the differences (silent when nothing is wrong).
>   Run as root for the most reliable read coverage.

**Examples**

```bash
  debsums -c                       # changed/missing files
  debsums -ce                      # restrict to /etc files only
  debsums --all-missing            # packages without checksums
  debsums -s                       # silent: exit 0 = clean
```

---

