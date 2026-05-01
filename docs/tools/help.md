# Help

[← Back to index](INDEX.md)

## cheat

> Curated + personal cheatsheets, searchable from the CLI

- **Status:** ✅ available
- **Requires:** `cheat`
- **Tags:** help,docs,cheat,reference
- **Plugin:** `tools.d/16-help/10-cheat.sh`

**Documentation**

>   Two layers:
>     1. `cheat-cheatsheets` - community-curated topics (tar, awk, sshd, …)
>     2. ~/.config/cheat/cheatsheets/personal - your own snippets, edit
>        with `cheat -e TOPIC`
> 
>   Useful flags:
>     -l, --list             list every cheatsheet
>     -s, --search QUERY     full-text search
>     -e, --edit TOPIC       open the topic in $EDITOR
>     -t, --tag TAG          filter by tag
>     -p, --path             show file path of TOPIC

**Examples**

```bash
  cheat tar
  cheat -l                       # list all
  cheat -s 'systemd'             # full-text search
  cheat -e mybackup              # edit/create personal sheet
```

---

## tldr

> Community examples for any command, no scrolling through 30 KB of man

- **Status:** ❌ not installed (`apt install tldr`)
- **Requires:** `tldr`
- **Tags:** help,docs,tldr,examples,reference
- **Plugin:** `tools.d/16-help/20-tldr.sh`

**Documentation**

>   Short, example-driven cheatsheets. Where `man rsync` is 4000 lines,
>   `tldr rsync` is the 5 commands you actually use, with explanations.
> 
>   First-time setup (once, ~5 MB):
>     tldr --update
> 
>   Useful flags:
>     -u, --update           refresh the local cache
>     -p, --platform NAME    linux | osx | windows | sunos
>     -L, --language LANG    fr | de | es | …
>     --list                 list every page available
>     -s, --search QUERY     full-text search across pages

**Examples**

```bash
  tldr rsync
  tldr -L fr tar
  tldr --search 'compress'
  tldr --update
```

---

## fzf history

> Fuzzy-search your full ~/.bash_history; copy or re-run

- **Status:** ✅ available
- **Requires:** `fzf`
- **Tags:** help,history,fzf,shell,bash
- **Plugin:** `tools.d/16-help/30-fzf-history.sh`

**Documentation**

>   fzf-powered scroll back through every command you've ever typed in
>   bash. The launcher reads ~/.bash_history (or $HISTFILE) directly so
>   it works even when run as a sub-shell that doesn't share history.
> 
>   On the result you can:
>     • Enter             print the command (Bash3lper traces it)
>     • Ctrl-Y            yank to clipboard if xclip/xsel is installed
>     • Esc               cancel
> 
>   Tip: bind this to Ctrl-R in your shell once you're hooked:
>     # ~/.bashrc
>     [ -f /usr/share/doc/fzf/examples/key-bindings.bash ] && \
>       source /usr/share/doc/fzf/examples/key-bindings.bash

**Examples**

```bash
  history | fzf
  tac ~/.bash_history | awk '!seen[$0]++' | fzf
```

---

