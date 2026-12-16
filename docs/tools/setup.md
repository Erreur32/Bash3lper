# Bash3lper setup

[← Back to index](INDEX.md)

## Add to .bashrc

> Add bash3lper alias and PATH entry to ~/.bashrc

- **Install:** `(bundled)`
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

- **Install:** `(bundled)`
- **Requires:** `bash`
- **Tags:** install,shell,bashrc,uninstall
- **Plugin:** `tools.d/98-setup/20-bashrc-del.sh`

**Documentation**

>   Backs up ~/.bashrc to ~/.bashrc.bak, then removes only what "Add to
>   .bashrc" wrote: the block between "# >>> bash3lper >>>" and
>   "# <<< bash3lper <<<", or the 3 exact lines of the older format
>   ("# Bash3lper", its alias, its PATH export). Your own lines that
>   mention Bash3lper are kept. Run `source ~/.bashrc` afterwards.

**Examples**

```bash
  sed -i.bak '/^# >>> bash3lper >>>$/,/^# <<< bash3lper <<<$/d' ~/.bashrc
```

---

## Fix Bash3lper perm.

> Reset ownership and rwX perms of the project tree

- **Install:** `(bundled)`
- **Requires:** `bash`
- **Tags:** permissions,maintenance
- **Plugin:** `tools.d/98-setup/30-fix-perms.sh`

**Documentation**

>   Runs the bundled `bashelper_fix_owner.sh` (chown + chmod -R u=rwX,go=).
>   The capital X gives +x only to directories - files are left as-is.

**Examples**

```bash
  bash scripts/bashelper_fix_owner.sh
```

---

## Enable image preview

> Patch ranger rc.conf for chafa preview; verify yazi auto-detection

- **Install:** `apt install chafa ranger`
- **Requires:** `bash`
- **Tags:** setup,images,preview,ranger,yazi,chafa
- **Plugin:** `tools.d/98-setup/40-image-preview.sh`

**Documentation**

>   Both file managers can show inline image thumbnails in their preview
>   pane. They take different approaches:
> 
>   • ranger  - needs two lines in ~/.config/ranger/rc.conf:
>                   set preview_images true
>                   set preview_images_method chafa
>               This wrapper adds them idempotently (creates rc.conf if
>               missing, makes a .bak before any change).
> 
>   • yazi    - auto-detects the best protocol at startup (kitty graphics,
>               iTerm2, sixel, chafa fallback). Nothing to configure: if
>               your terminal supports any of those, image preview just
>               works. We just print the detected version and capabilities
>               so you know what to expect.
> 
>   After running, open ranger or yazi and navigate onto an image - the
>   right-hand preview pane should render it.

**Examples**

```bash
  ranger --copy-config=rc            # generate a default rc.conf
  yazi --version                     # check yazi version & build info
  chafa -V                           # show chafa terminal capabilities
```

---

## Install modern Unix

> One-shot install of bat, eza, fd, ripgrep, fzf, tldr, dust, hyperfine, …

- **Install:** `(built-in)`
- **Requires:** `apt-get`
- **Tags:** setup,modern,bulk-install,modern-unix
- **Plugin:** `tools.d/98-setup/50-modern-unix-install.sh`

**Documentation**

>   Curated bulk-install for the "modern Unix" pack. Pulls everything
>   that's available on Debian/Ubuntu via apt:
>     bat eza fd-find ripgrep fzf tealdeer du-dust duf hyperfine zoxide btop btm procs stress-ng fio iperf3
> 
>   Then drops symlinks for the Debian-renamed binaries into ~/.local/bin
>   so the upstream names work (`bat` instead of `batcat`, `fd` instead of `fdfind`).
>   ~/.local/bin must be in your PATH for those symlinks to take effect - most
>   distros add it automatically; if not, add this to ~/.bashrc:
>       export PATH="$HOME/.local/bin:$PATH"
> 
>   Tools NOT in apt (gping, ouch, dog, xh, procs, bandwhich) need to be
>   pulled separately from their GitHub releases or via cargo. Each tool's
>   entry in Bash3lper carries its own install hint.

**Examples**

```bash
  apt install bat eza fd-find ripgrep fzf tealdeer du-dust hyperfine btop
  ln -sf /usr/bin/batcat ~/.local/bin/bat
  ln -sf /usr/bin/fdfind ~/.local/bin/fd
```

---

