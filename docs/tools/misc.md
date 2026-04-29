# Misc

[← Back to index](INDEX.md)

## tty-clock

> Big ASCII clock

- **Status:** ❌ not installed (`apt install tty-clock`)
- **Requires:** `tty-clock`
- **Tags:** fun,clock
- **Plugin:** `tools.d/99-misc/10-clock.sh`

**Documentation**

>   Quick way to display the current time fullscreen on a terminal.
>   Press q or Ctrl-C to quit.

**Examples**

```bash
  tty-clock -csb -C 6           # centered, seconds, blink, color 6
  tty-clock -t                  # 12-hour
  tty-clock -a 100000           # update every 100 ms
```

---

## Fix Bash3lper permissions

> Reset ownership and rwX perms of the project tree

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** permissions,maintenance
- **Plugin:** `tools.d/99-misc/20-fix-perms.sh`

**Documentation**

>   Runs the bundled `bashelper_fix_owner.sh` (chown + chmod -R u=rwX,go=).
>   The capital X gives +x only to directories — files are left as-is.

**Examples**

```bash
  bash scripts/bashelper_fix_owner.sh
```

---

## Add to .bashrc

> Add bash3lper alias and PATH entry to ~/.bashrc

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** install,shell,bashrc
- **Plugin:** `tools.d/99-misc/30-bashrc-add.sh`

**Documentation**

>   Appends an alias and PATH export to ~/.bashrc so `bash3lper` is on
>   PATH from any directory. Idempotent: skips if already present.

**Examples**

```bash
  echo 'alias bashelper="$PWD/bash3lper"' >> ~/.bashrc
  echo 'export PATH=$PATH:'"$PWD" >> ~/.bashrc
```

---

## Remove from .bashrc

> Strip bash3lper-related lines from ~/.bashrc (with backup)

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** install,shell,bashrc,uninstall
- **Plugin:** `tools.d/99-misc/40-bashrc-del.sh`

**Documentation**

>   Backs up ~/.bashrc → ~/.bashrc.bak then deletes lines containing
>   "Bash3lper". Run `source ~/.bashrc` (or open a new shell) afterwards.

**Examples**

```bash
  sed -i.bak '/Bash3lper/d' ~/.bashrc
```

---

