# Packages

[← Back to index](INDEX.md)

## apt update

> Refresh package lists and show upgradable packages

- **Status:** ✅ available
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

- **Status:** ✅ available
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

- **Status:** ✅ available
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

- **Status:** ✅ available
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

- **Status:** ✅ available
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

