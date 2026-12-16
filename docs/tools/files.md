# File managers

[← Back to index](INDEX.md)

## yazi

> Modern Rust file manager with image preview & async I/O

- **Install:** `curl -fsSL https://github.com/sxyazi/yazi/releases/latest/download/yazi-x86_64-unknown-linux-musl.zip -o /tmp/yazi.zip && sudo unzip -j -o /tmp/yazi.zip 'yazi-x86_64-unknown-linux-musl/yazi' 'yazi-x86_64-unknown-linux-musl/ya' -d /usr/local/bin && sudo chmod +x /usr/local/bin/yazi /usr/local/bin/ya && rm /tmp/yazi.zip`
- **Requires:** `yazi`
- **Tags:** files,manager,interactive,vim,preview,rust,async
- **Plugin:** `tools.d/10-files/05-yazi.sh`

**Documentation**

>   The current "best of breed" terminal file manager: image previews
>   (kitty/iTerm2 graphics protocol or sixel), async everything, plugin
>   system in Lua, vim-like keys.
> 
>   Keys:    h j k l        navigate
>            <space>        select         v        toggle visual
>            y / x / p / d  yank / cut / paste / delete
>            f              find           /        search
>            ;              command        :        shell
>            t              new tab        Tab/T    next/prev tab
>            q              quit           Q        quit (no cd)

**Examples**

```bash
  yazi                       # default
  yazi --cwd-file /tmp/cwd   # quit-and-cd
  ya pack -a yazi-rs/plugins/full-border  # plugin install (cli)
```

---

## Midnight Commander

> Two-pane orthodox file manager with built-in editor and shell

- **Install:** `apt install mc`
- **Requires:** `mc`
- **Tags:** files,manager,interactive,classic,ftp,sftp
- **Plugin:** `tools.d/10-files/10-mc.sh`

**Documentation**

>   The classic Norton-Commander-style two-pane file manager. Built-in viewer,
>   editor (mcedit), shell, archive browsing, and VFS for FTP/SFTP/SMB.
> 
>   Keys:    F1 help     F2 user menu     F3 view     F4 edit
>            F5 copy     F6 move/rename   F7 mkdir    F8 delete
>            F9 menu     F10 quit         Tab swap panels
>            Ctrl-O      drop to shell, Ctrl-O again returns
>            Ctrl-\      directory hotlist
>            Alt-?       find file
>   VFS:     /#sh:user@host/path        (sftp)
>            /#ftp:user@host/path       (ftp)

**Examples**

```bash
  mc                                  # current dir
  mc /etc /var/log                    # set both panels at start
  mc -b                               # black/white (over slow links)
  mc -e file.txt                      # mcedit only
  mcedit file                         # standalone editor
  mcview file                         # standalone viewer
```

---

## superfile (spf)

> Pretty modern TUI file manager with multi-pane & previews (Go)

- **Install:** `bash -c "$(curl -sLSf https://superfile.netlify.app/install.sh)"`
- **Requires:** `spf`
- **Tags:** files,manager,interactive,modern,go,preview,tui
- **Plugin:** `tools.d/10-files/15-superfile.sh`

**Documentation**

>   Eye-candy TUI written in Go (https://github.com/yorukot/superfile).
>   Multi-pane / multi-tab, sidebar with pinned dirs, image preview,
>   metadata panel, fuzzy search, git status, themes.
> 
>   Install on Debian 12 (NOT in apt repos - choose ONE, no cargo needed):
>     • One-liner (prebuilt binary, drops in ~/.local/bin):
>         bash -c "$(curl -sLSf https://superfile.netlify.app/install.sh)"
>     • Manual prebuilt release (audit before running):
>         curl -L -o /tmp/spf.tgz \
>           https://github.com/yorukot/superfile/releases/latest/download/superfile-linux-amd64.tar.gz
>         tar -xzf /tmp/spf.tgz -C /tmp && sudo install -m755 /tmp/spf /usr/local/bin/spf
>     • Build from source: only if you already have Go ≥ 1.22
>         go install github.com/yorukot/superfile@latest
> 
>   Movement: h j k l (or arrows)         g/G       top / bottom
>             Tab / Shift-Tab             switch panel
>             n / w                       new tab / close tab
>   Files:    space        select         a         select all
>             c / x / v    copy / cut / paste
>             d            delete         R         rename
>             D            move to trash  Ctrl-D    permanent delete
>   Sidebar:  s            toggle         p         pin / unpin
>   Other:    /            search         f         fuzzy find
>             ?            help           q         quit
> 
>   Config:   ~/.config/superfile/         (theme, hotkeys, plugins)

**Examples**

```bash
  spf                              # current dir
  spf /etc /var/log                # open multiple paths in tabs
  spf --help                       # CLI flags
  spf --print-last-dir /tmp/cwd    # quit-and-cd integration
```

---

## nnn

> Tiny, blazing-fast vim-keys file manager

- **Install:** `apt install nnn`
- **Requires:** `nnn`
- **Tags:** files,manager,interactive,minimal,vim
- **Plugin:** `tools.d/10-files/20-nnn.sh`

**Documentation**

>   Single C binary, no dependencies, vim-style keys. Has plugins via env
>   variable NNN_PLUG. Quit-and-cd works if you source the bash hook.
> 
>   Movement: h j k l (or arrows) · g/G top/bottom
>   Selection: SPACE select · m batch-mark · a select-all
>   Actions:   ! shell · e edit · o open-with · D details · . hidden
>              p archive · ; plugin menu · ? help
>   Quit:      q quit · ^Q quit-no-cd · 1-4 contexts

**Examples**

```bash
  nnn                          # default
  nnn -e                       # text mode (no images)
  nnn -d                       # detail mode
  nnn -P f                     # launch plugin "f"
  # Quit and cd into last dir (add to .bashrc):
  #   source /usr/share/nnn/quitcd/quitcd.bash_zsh
  #   alias n=n_quitcd
```

---

## ranger

> Three-pane vim-keys file manager with previews (Python)

- **Install:** `apt install ranger`
- **Requires:** `ranger`
- **Tags:** files,manager,interactive,vim,preview,python
- **Plugin:** `tools.d/10-files/30-ranger.sh`

**Documentation**

>   Three-column Miller layout: parent / current / preview. Strong preview
>   pipeline (text, images via w3m, archives, PDFs) and a powerful config
>   in ~/.config/ranger/.
> 
>   Keys:    h j k l navigate     gg / G    top / bottom
>            f       fasd-like search       cd <path>
>            yy / dd / pp         yank / cut / paste
>            cw      rename                 :delete (or DD)
>            zh      toggle hidden          S         drop to shell
>            r       open with...           Q         quit

**Examples**

```bash
  ranger                          # current dir
  ranger /etc                     # start in /etc
  ranger --copy-config=all        # generate user config
  # Quit-and-cd: alias r='ranger --choosedir=$HOME/.rangerdir; LASTDIR=$(cat $HOME/.rangerdir); cd "$LASTDIR"'
```

---

## lf

> Ranger-like file manager in Go (single binary, fast)

- **Install:** `apt install lf`
- **Requires:** `lf`
- **Tags:** files,manager,interactive,vim,preview,go
- **Plugin:** `tools.d/10-files/40-lf.sh`

**Documentation**

>   Inspired by ranger but rewritten in Go: single static binary, much faster
>   startup, simpler config (~/.config/lf/lfrc).
> 
>   Keys:    h j k l       navigate
>            gg / G        top / bottom
>            <space>       (un)select       u   unselect-all
>            d             cut              y   yank        p   paste
>            r             rename           D   delete
>            i             page             e   edit
>            $             shell            !   shell with file
>            :command      ex-mode          q   quit

**Examples**

```bash
  lf                                # current dir
  lf -last-dir-path /tmp/lf-cwd     # quit-and-cd integration
  lf -doc                           # show all settings/commands
```

---

## broot

> Tree-based fuzzy navigator with preview (Rust)

- **Install:** `apt install broot`
- **Requires:** `broot`
- **Tags:** files,manager,fuzzy,tree,rust,interactive
- **Plugin:** `tools.d/10-files/60-broot.sh`

**Documentation**

>   Different paradigm: shows a fuzzy-filtered tree of the dir, lets you
>   apply verbs (open, rename, copy, ...). Pairs well with `br` shell hook
>   for quit-and-cd.
> 
>   Keys:    type to filter             Tab  cycle results
>            Enter   verb-default       Esc  cancel
>            :rm/:cp/:mv/:mkdir         (verbs)
>            ?       help               q    quit

**Examples**

```bash
  broot                       # current dir
  broot -hi                   # show hidden + ignored
  broot --sizes               # display sizes
  br                          # alias from `broot --install` (does cd on quit)
```

---

## xplr

> Hackable, minimal, fast Rust file manager with Lua config

- **Install:** `(not packaged in Debian 13, prebuilt binary: see the Install section of the doc)`
- **Requires:** `xplr`
- **Tags:** files,manager,interactive,vim,rust,lua,hackable
- **Plugin:** `tools.d/10-files/80-xplr.sh`

**Documentation**

>   Fully scriptable TUI written in Rust (https://github.com/sayanarijit/xplr).
>   Designed as a UI framework: every keymap, layout and node renderer is
>   defined in Lua, so you can extend it into a fuzzy file picker, a
>   bookmark manager, etc.
> 
>   Install on Debian 12 (NOT in apt repos - choose ONE, no cargo needed):
>     • Prebuilt static binary (recommended, drops in /usr/local/bin):
>         curl -L -o /tmp/xplr.tgz \
>           https://github.com/sayanarijit/xplr/releases/latest/download/xplr-linux.tar.gz
>         tar -xzf /tmp/xplr.tgz -C /tmp && sudo install -m755 /tmp/xplr /usr/local/bin/xplr
>     • From source (only if you already have a Rust toolchain):
>         cargo install --locked xplr
>     Cargo on Debian 12 → only worth it if you already use Rust; for a
>     single binary, prefer the prebuilt release above.
> 
>   Modes:    default · selection · search · filter · sort · action
>   Movement: h j k l   (or arrows)        gg / G    top / bottom
>             Enter / l                    enter dir
>             Backspace / h                go up
>   Files:    space        toggle select   v         visual select
>             c / m / d    copy / move / delete (via :action)
>             r            rename          .         toggle hidden
>   Search:   /            fuzzy           f         filter
>   Other:    :            command mode    ?         help
>             q            quit            Q         quit-and-print
> 
>   Config:   ~/.config/xplr/init.lua          (Lua - full power)
>   Plugins:  https://github.com/sayanarijit/xplr/wiki

**Examples**

```bash
  xplr                          # current dir
  xplr /etc                     # start in /etc
  xplr --read-only              # safe browsing mode
  # Quit-and-cd:
  #   cd "$(xplr --print-pwd-as-result)"
  # Fuzzy file picker:
  #   nvim "$(xplr --print-result-as-json | jq -r '.[]')"
```

---

