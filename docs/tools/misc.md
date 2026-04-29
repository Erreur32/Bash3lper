# Misc

[← Back to index](INDEX.md)

## tty-clock

> Big ASCII clock

- **Status:** ✅ available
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

## Fix Bash3lper perm.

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

## figlet

> ASCII-art text rendering with 460+ fonts (and optional lolcat)

- **Status:** ✅ available
- **Requires:** `figlet`
- **Tags:** fun,ascii,banner,text,figlet,lolcat
- **Plugin:** `tools.d/99-misc/50-figlet.sh`

**Documentation**

>   Renders text as large ASCII art. Bash3lper auto-discovers fonts from:
>       /usr/share/figlet/         (system, ~30 fonts)
>       /home/tools/figlet-fonts/  (custom, ~430 fonts)
>       ~/.figlet/                 (user-local, if present)
> 
>   This launcher gives you an interactive flow:
>     1. type the text
>     2. choose a font (substring match, '?' = sample 30 fonts, 'l' = list all)
>     3. choose width (terminal cols by default)
>     4. optionally pipe through lolcat (rainbow colors)
> 
>   Useful figlet flags (when running directly):
>     -f FONT          pick a font
>     -d DIR           extra font directory
>     -w COLS          output width
>     -c / -l / -r     center / left / right
>     -k               kerning (smush less)
>     -W               full width (no smushing)
>     -p / -n          paragraph mode / normal
>     -t               width = terminal width
>     figlet -I2       print figlet's font directory
>     showfigfonts     show every system font with a sample

**Examples**

```bash
  figlet "Hello"
  figlet -f slant -c -w 120 "Banner"
  figlet -d /home/tools/figlet-fonts -f "3D Diagonal" "Hi"
  figlet "Hello" | lolcat
  figlet -f banner -c "WARNING" | lolcat -a -d 2     # animated
  toilet -f future -F border --gay "Hello"           # toilet alternative
Build a list of "fontname<TAB>fontdir" from all known font directories.
```

---

## lolcat

> Rainbow-color any input. Pipe stdin through it for instant joy.

- **Status:** ✅ available
- **Requires:** `lolcat`
- **Tags:** fun,color,rainbow,pipe
- **Plugin:** `tools.d/99-misc/60-lolcat.sh`

**Documentation**

>   Reads stdin, writes the same content with a rainbow gradient. Pairs
>   especially well with figlet, fortune and cowsay.
> 
>   Useful flags:
>     -p N       spread (color length, default 3.0)
>     -F N       frequency (default 0.1; smaller = wider rainbow)
>     -S N       seed for deterministic colors
>     -a         animate (simulated typing of colors)
>     -d N       duration of animation (in 'n' frames)
>     -t         truecolor (24-bit) — needs a 24-bit terminal
>     -f         force coloring even when not on a TTY

**Examples**

```bash
  echo "Hello" | lolcat
  ls --color=always | lolcat
  figlet -f slant "Yay" | lolcat -a -d 1
  fortune | cowsay | lolcat
  uname -a | lolcat -F 0.3 -p 2
  curl -s https://api.github.com | jq . | lolcat -t
```

---

