# Text & Files

[← Back to index](INDEX.md)

## bat

> Syntax highlighting + git diff markers + line numbers

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** text,files,view,syntax,bat,batcat
- **Plugin:** `tools.d/15-textfiles/10-bat.sh`

**Documentation**

>   Drop-in cat replacement: syntax highlighting, line numbers, git diff
>   gutter, paging, themes. On Debian the binary is renamed `batcat` to
>   avoid colliding with bacula-console-bat - this entry resolves both.
> 
>   Common flags:
>     -p, --plain               no decorations (raw highlight)
>     -A, --show-all            show non-printable chars (like cat -A)
>     -n, --number              line numbers only (no header)
>     --diff                    only show lines around git diffs
>     --paging=never            no pager
>     --theme=THEME             pick a theme (`bat --list-themes`)
>     -l, --language LANG       force a syntax (`bat --list-languages`)

**Examples**

```bash
  bat /etc/nginx/nginx.conf
  bat --diff src/file.go
  bat -A /etc/hosts            # reveal hidden chars
  bat --list-themes | head
Resolve bat or Debian-renamed batcat.
```

---

## eza

> ls with icons, git status, tree mode, colored types

- **Status:** ✅ available
- **Requires:** `eza`
- **Tags:** text,files,ls,eza,list
- **Plugin:** `tools.d/15-textfiles/20-eza.sh`

**Documentation**

>   Maintained fork of `exa`. Extras worth knowing:
>     -l --long              long listing
>     -a --all               include dotfiles
>     -h --header            column headers
>     --git                  per-file git status (M, ?, !, +)
>     --icons                Nerd Font glyphs (need a NF terminal)
>     -T --tree              tree view
>     -L N --level N         tree depth
>     -s size|name|modified  sort key
>     --no-permissions       slim columns

**Examples**

```bash
  eza --git --long --header --icons
  eza -T -L 2                  # tree, 2 levels
  eza -la --git
  eza --sort=size -l           # biggest first
```

---

## fd

> Fast file finder, sane regex defaults, .gitignore-aware

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** text,files,find,fd,search
- **Plugin:** `tools.d/15-textfiles/30-fd.sh`

**Documentation**

>   On Debian the binary is `fdfind` (collision with another package).
>   This entry resolves both.
> 
>   Useful flags:
>     -H, --hidden               include dotfiles
>     -I, --no-ignore            ignore .gitignore / .fdignore
>     -t f|d|l|x                 file / dir / symlink / executable
>     -e EXT                     restrict to extension
>     -E PATTERN                 exclude
>     -x CMD                     exec on each result (parallel)
>     -d N                       max depth

**Examples**

```bash
  fd '\.conf$' /etc
  fd -t f -e log /var/log
  fd -H -I '\.gitignore'
  fd '\.tmp$' -x rm           # delete every match
Debian renamed fd → fdfind. Some users symlink it back to ~/.local/bin/fd.
```

---

## ripgrep (rg)

> Recursive grep, faster, .gitignore-aware, by default

- **Status:** ✅ available
- **Requires:** `rg`
- **Tags:** text,files,grep,ripgrep,search
- **Plugin:** `tools.d/15-textfiles/40-ripgrep.sh`

**Documentation**

>   The Rust grep replacement. Defaults that matter:
>     • respects .gitignore / .ignore / .rgignore by default
>     • skips binary files (use -a to disable)
>     • multi-thread, MUCH faster than grep -r
> 
>   Common flags:
>     -i                 case-insensitive
>     -S                 smart-case (lowercase=insensitive, mixed=sensitive)
>     -w                 whole word
>     -t TYPE            restrict to language type (`rg --type-list`)
>     -F                 fixed strings (no regex)
>     -A N / -B N / -C N after / before / context lines
>     --hidden -uu       walk dotfiles + ignore .gitignore (full search)
>     -l                 just print matching files
>     -c                 just count matches per file
>     --json             machine-readable output

**Examples**

```bash
  rg "TODO" src/
  rg -i 'connection refused' /var/log
  rg -t rust 'fn main'
  rg --hidden -uu 'password' /etc
```

---

## fzf files

> Pick a file with fuzzy search + bat preview

- **Status:** ✅ available
- **Requires:** `fzf`
- **Tags:** text,files,fuzzy,fzf,find,interactive
- **Plugin:** `tools.d/15-textfiles/50-fzf-files.sh`

**Documentation**

>   Drops you into an interactive fuzzy-finder rooted at the directory
>   you pick. Files come from fd if installed (faster, .gitignore-aware),
>   otherwise from `find`. Selected file is shown in fullscreen via bat.
> 
>   fzf keys:
>     ↑ ↓ / Ctrl-J Ctrl-K   move
>     /                      enter typing mode
>     Tab                    multi-select (Enter prints all)
>     Ctrl-/                 toggle preview pane
>     Esc / Ctrl-C           cancel

**Examples**

```bash
  fzf
  fd | fzf --preview 'bat --color=always {}'
  find /etc -type f | fzf
```

---

## ouch

> Compress / extract any format (tar, zip, 7z, gz, zst, …) one CLI

- **Status:** ❌ not installed (`curl -fsSL https://github.com/ouch-org/ouch/releases/latest/download/ouch-x86_64-unknown-linux-gnu.tar.gz | sudo tar -xzf - -C /usr/local/bin --strip-components=1 --wildcards '*/ouch' && sudo chmod +x /usr/local/bin/ouch`)
- **Requires:** `ouch`
- **Tags:** text,files,archive,compress,extract,ouch
- **Plugin:** `tools.d/15-textfiles/60-ouch.sh`

**Documentation**

>   One CLI for every archive format. Auto-detects on decompress, picks
>   format from extension on compress. Supports: .tar .zip .7z .rar
>   .gz .bz2 .xz .zst .lz4 .lzma and any combination of those.
> 
>   Subcommands (also aliased: d, c, l):
>     decompress FILE...    extract one or many archives
>     compress FILES OUT    create OUT from FILES (format from OUT extension)
>     list FILE             list archive contents without extracting

**Examples**

```bash
  ouch decompress backup.tar.zst
  ouch d *.zip
  ouch compress src/ out.tar.zst
  ouch list big.7z
```

---

## unp

> Universal "unpack anything" - tar, zip, 7z, rar, deb, rpm, dmg, ...

- **Status:** ❌ not installed (`apt install unp`)
- **Requires:** `unp`
- **Tags:** text,files,archive,extract,unp
- **Plugin:** `tools.d/15-textfiles/65-unp.sh`

**Documentation**

>   Wrapper around dozens of extractors, picks the right one from the
>   filename. Companion to ouch (which also covers compression). Useful
>   when you don't remember whether it's `tar -xzf`, `unzip`, `7z x`,
>   `bsdtar`, `dpkg -x`, `unrar x`, ...
> 
>   Pass several archives at once, unp extracts each into its own subdir.
>   `-u` upgrades the extractor list.

**Examples**

```bash
  unp pkg.deb
  unp archive.tar.zst src.zip thing.7z      # several at once
  unp -u                                    # show installed extractors
```

---

## dust

> Tree-shaped du, biggest first, no navigation needed

- **Status:** ❌ not installed (`apt install dust  ||  cargo install du-dust`)
- **Requires:** `dust`
- **Tags:** disk,du,dust,report,size
- **Plugin:** `tools.d/15-textfiles/70-dust.sh`

**Documentation**

>   Complement to ncdu: ncdu navigates, dust prints. Tree-shaped report,
>   sorted by size descending, with a colored bar showing each path's
>   share of its parent. Limit the depth so the output stays scannable.
> 
>   Useful flags:
>     -d N            max depth (default unlimited)
>     -n N            top N entries per level (default 1 + bigger only)
>     -r              reverse: smallest first
>     -x              stay on one filesystem
>     -P              follow symlinks
>     -X PATTERN      ignore matching paths
>     --no-percent-bars  plain numbers

**Examples**

```bash
  dust -d 3 /var
  dust -x /                  # rootfs only
  dust -d 2 -X .git ~/dev
  dust -r ~                  # smallest items first
```

---

