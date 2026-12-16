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

## figlet

> ASCII-art text rendering with 460+ fonts (and optional lolcat)

- **Status:** ✅ available
- **Requires:** `figlet`
- **Tags:** fun,ascii,banner,text,figlet,lolcat
- **Plugin:** `tools.d/99-misc/20-figlet.sh`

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

- **Status:** ❌ not installed (`apt install lolcat`)
- **Requires:** `lolcat`
- **Tags:** fun,color,rainbow,pipe
- **Plugin:** `tools.d/99-misc/30-lolcat.sh`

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
>     -t         truecolor (24-bit) - needs a 24-bit terminal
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

## chafa

> Render images, GIFs and videos as terminal art (sixel / kitty / ANSI)

- **Status:** ❌ not installed (`apt install chafa`)
- **Requires:** `chafa`
- **Tags:** fun,images,ascii,sixel,terminal,chafa
- **Plugin:** `tools.d/99-misc/40-chafa.sh`

**Documentation**

>   chafa converts pictures (PNG/JPG/GIF/WebP/SVG…) and short videos into
>   colored terminal art. It auto-detects the best protocol (sixel / kitty /
>   iTerm2) and falls back to truecolor Unicode blocks otherwise.
> 
>   Project page: https://github.com/hpjansson/chafa
> 
>   This launcher gives you an interactive flow:
>     1. type the path or URL of an image (URLs require curl/wget)
>     2. pick output mode (auto / symbols / sixel / kitty / iterm)
>     3. pick size (defaults to current terminal size)
>     4. animated GIFs auto-loop until you hit Ctrl-C
> 
>   Useful chafa flags (when running directly):
>     -f, --format MODE        symbols | sixels | kitty | iterm | ansi
>     -s, --size  WxH          target size in cells (e.g. 80x40, 0x40)
>     -c, --colors MODE        none | 2 | 8 | 16 | 240 | 256 | full
>     --symbols  CLASSES       e.g. block, ascii, braille, all
>     --fg-only / --bg-only    use foreground or background only
>     --duration SECS          stop animations after N seconds
>     --speed N                animation playback speed (default 1.0)
>     --threshold N            transparency cutoff (0..1)
>     -V, --version            print version + detected terminal capabilities

**Examples**

```bash
  chafa image.png
  chafa -f sixels -s 100x40 photo.jpg          # sixel @ 100x40 cells
  chafa --duration 5 anim.gif                  # play 5s of a GIF
  chafa -c full --symbols block,space portrait.jpg
  chafa -V                                     # show terminal capabilities
```

---

## Image browser

> TUI image gallery - fuzzy filename search with live chafa preview

- **Status:** ❌ not installed (`apt install fzf chafa`)
- **Requires:** `fzf chafa`
- **Tags:** fun,images,tui,browser,fzf,chafa
- **Plugin:** `tools.d/99-misc/50-image-browser.sh`

**Documentation**

>   Lightweight gallery for any directory of pictures. Left pane = fuzzy-
>   searchable list of images, right pane = live chafa preview, Enter to
>   open the selected image fullscreen, q to leave the fullscreen view, Esc
>   to quit the browser.
> 
>   Why this and not a full file manager?
>   • zero config - works as soon as fzf and chafa are installed
>   • works over SSH on minimal terminals (chafa falls back to Unicode
>     blocks in the preview pane and to sixels/kitty in fullscreen if
>     your terminal supports it)
>   • respects symlinks and globs PNG/JPG/GIF/WebP/BMP/SVG/TIFF
> 
>   Power-user keys inside fzf:
>     ↑ ↓ / Ctrl-J Ctrl-K   move
>     Tab                   multi-select (then Enter to slideshow them)
>     Ctrl-/                toggle preview pane
>     Ctrl-R                refresh listing

**Examples**

```bash
  fzf --preview 'chafa -f symbols -s 80x40 {}'   # raw equivalent
  chafa -f sixels image.png                       # one-shot render
  timg --grid=4x4 dir/                            # alternative: timg grid
Find image files under a directory (max 4 levels deep), printing relative
paths so the fzf list stays readable.
```

---

## Translate (online)

> translate-shell - Google/Bing/Yandex backends, zero config

- **Status:** ❌ not installed (`(not packaged in Debian 13, see https://github.com/soimort/translate-shell)`)
- **Requires:** `trans`
- **Tags:** fun,language,translate,online,google,trans
- **Plugin:** `tools.d/99-misc/60-translate.sh`

**Documentation**

>   First-choice translator: no API key, no setup, works on any box with
>   internet. Wraps the `trans` CLI from translate-shell.
> 
>   This launcher gives you three modes:
>     1. one-shot - type the text, get the translation
>     2. REPL    - leave text empty to drop into `trans -shell`
>     3. brief   - `-b` mode (one-line output, scriptable)
> 
>   Useful trans flags (when running directly):
>     trans :fr "hello"               # auto-detect → French
>     trans en:de "good morning"      # English → German
>     trans -b :fr "summary"          # brief output (one line)
>     trans -d :fr "ambiguous"        # dictionary-style output
>     trans -shell                    # interactive REPL
>     trans -e bing :fr "hi"          # use Bing instead of Google
>     trans -R                        # list available targets
> 
>   Privacy note: text leaves your machine. For sensitive content use the
>   "Translate (offline)" entry which keeps everything local.

**Examples**

```bash
  trans :fr "Hello world"
  trans en:fr -b "How are you?"
  echo "Some sentence." | trans :de
  trans -shell                    # full interactive REPL
```

---

## Translate (offline)

> argos-translate - local neural translation, 100% offline

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** fun,language,translate,offline,local,argos,privacy
- **Plugin:** `tools.d/99-misc/70-translate-offline.sh`

**Documentation**

>   Privacy-first translator: nothing leaves your machine. Uses argos-translate
>   (neural MT models, ~80-200 MB per language pair). Models are downloaded
>   once via `argospm` then run locally.
> 
>   Where this tool looks for argos-translate (in order):
>     1. argos-translate on $PATH                       (system pip install)
>     2. ~/.venvs/argos/bin/argos-translate             (recommended venv)
>     3. $BASH3LPER_ARGOS_BIN                           (override)
> 
>   First-time setup (Debian - pick ONE):
>     # Option A - venv (recommended, no system breakage)
>     apt install python3-venv python3-pip
>     python3 -m venv ~/.venvs/argos
>     source ~/.venvs/argos/bin/activate
>     pip install argostranslate
>     # Option B - system-wide (Debian 12+ requires the override)
>     pip install argostranslate --break-system-packages
> 
>   Install language pairs (one-time, with internet):
>     argospm update
>     argospm install translate-en_fr translate-fr_en
>     argospm list                       # show installed pairs
>     argospm search                     # show available pairs
> 
>   Once a pair is installed, this entry runs fully offline.

**Examples**

```bash
  argos-translate --from-lang en --to-lang fr "Hello world"
  echo "Bonjour" | argos-translate --from-lang fr --to-lang en
  argospm install translate-en_de        # add a pair
Resolve the argos-translate binary across common install layouts.
```

---

## rcconf live

> Hybrid rcconf - toggle services enable/disable in a dialog TUI

- **Status:** ❌ not installed (`apt install dialog`)
- **Requires:** `dialog`
- **Tags:** services,systemd,sysv,rcconf,toggle,interactive
- **Plugin:** `tools.d/99-misc/80-rcconf.sh`

**Documentation**

>   Wrapper around the bundled `scripts/bashelper_rcconflive.sh`. Builds a
>   full-screen `dialog` checklist of every service unit (systemd) or
>   /etc/init.d entry (sysv), with currently-enabled units listed first
>   (color-coded ON/OFF) so you can flip them with Space and apply with
>   Enter. The list refreshes automatically after each apply, so you stay
>   in the same loop.
> 
>   How it works under the hood:
>     • detects systemd vs. sysv via `pidof systemd`
>     • systemd: `systemctl list-unit-files --type=service`
>                apply ⇒ systemctl enable / disable
>     • sysv:    iterates `/etc/init.d/*` + checks /etc/rc?.d/S* presence
>                apply ⇒ update-rc.d defaults / -f remove
> 
>   Needs root because it changes the boot-time service set. Esc exits the
>   dialog cleanly.

**Examples**

```bash
  bashelper_rcconflive.sh
  systemctl list-unit-files --type=service --state=enabled
  sudo update-rc.d NAME defaults     # sysv enable
  sudo update-rc.d -f NAME remove    # sysv disable
```

---

## About / Erreur32

> About the author + ANSI banners (erreur32 + echosystem)

- **Status:** ✅ available
- **Requires:** `bash`
- **Tags:** about,info,banner,easter
- **Plugin:** `tools.d/99-misc/90-about.sh`

**Documentation**

>   Prints the project's two ANSI-art banners plus a short bio:
>   erreur32.txt → top, the echosystem.fr ban → bottom, with the about text
>   sandwiched between. Resilient: if either file is missing, the entry
>   prints what's available and notes what's missing.

**Examples**

```bash
  cat erreur32.txt
  cat echo-ban.txt
```

---

