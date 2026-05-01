# Bash3lper setup

[← Back to index](INDEX.md)

## Add to .bashrc

> Add bash3lper alias and PATH entry to ~/.bashrc

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** install,shell,bashrc
- **Plugin:** `tools.d/98-setup/10-bashrc-add.sh`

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
- **Plugin:** `tools.d/98-setup/20-bashrc-del.sh`

**Documentation**

>   Backs up ~/.bashrc → ~/.bashrc.bak then deletes lines containing
>   "Bash3lper". Run `source ~/.bashrc` (or open a new shell) afterwards.

**Examples**

```bash
  sed -i.bak '/Bash3lper/d' ~/.bashrc
```

---

## Fix Bash3lper perm.

> Reset ownership and rwX perms of the project tree

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** permissions,maintenance
- **Plugin:** `tools.d/98-setup/30-fix-perms.sh`

**Documentation**

>   Runs the bundled `bashelper_fix_owner.sh` (chown + chmod -R u=rwX,go=).
>   The capital X gives +x only to directories — files are left as-is.

**Examples**

```bash
  bash scripts/bashelper_fix_owner.sh
```

---

## Enable image preview (ranger + yazi)

> Patch ranger rc.conf for chafa preview; verify yazi auto-detection

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** setup,images,preview,ranger,yazi,chafa
- **Plugin:** `tools.d/98-setup/40-image-preview.sh`

**Documentation**

>   Both file managers can show inline image thumbnails in their preview
>   pane. They take different approaches:
> 
>   • ranger  — needs two lines in ~/.config/ranger/rc.conf:
>                   set preview_images true
>                   set preview_images_method chafa
>               This wrapper adds them idempotently (creates rc.conf if
>               missing, makes a .bak before any change).
> 
>   • yazi    — auto-detects the best protocol at startup (kitty graphics,
>               iTerm2, sixel, chafa fallback). Nothing to configure: if
>               your terminal supports any of those, image preview just
>               works. We just print the detected version and capabilities
>               so you know what to expect.
> 
>   After running, open ranger or yazi and navigate onto an image — the
>   right-hand preview pane should render it.

**Examples**

```bash
  ranger --copy-config=rc            # generate a default rc.conf
  yazi --version                     # check yazi version & build info
  chafa -V                           # show chafa terminal capabilities
```

---

