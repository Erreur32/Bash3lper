# File managers

[← Back to index](INDEX.md)

## Midnight Commander

> Two-pane orthodox file manager with built-in editor and shell

- **Status:** ✅ available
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

## nnn

> Tiny, blazing-fast vim-keys file manager

- **Status:** ✅ available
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

- **Status:** ❌ not installed (`apt install ranger`)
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

- **Status:** ❌ not installed (`apt install lf`)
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

## yazi

> Modern Rust file manager with image preview & async I/O

- **Status:** ❌ not installed (`cargo install --locked yazi-fm yazi-cli`)
- **Requires:** `yazi`
- **Tags:** files,manager,interactive,vim,preview,rust,async
- **Plugin:** `tools.d/10-files/50-yazi.sh`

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

## broot

> Tree-based fuzzy navigator with preview (Rust)

- **Status:** ❌ not installed (`apt install broot`)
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

