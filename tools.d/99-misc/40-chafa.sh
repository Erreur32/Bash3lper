#!/usr/bin/env bash
# title:    chafa
# desc:     Render images, GIFs and videos as terminal art (sixel / kitty / ANSI)
# requires: chafa
# install:  apt install chafa
# cmd:      chafa [opts] <image-or-url>
# tags:     fun,images,ascii,sixel,terminal,chafa
# doc: |
#   chafa converts pictures (PNG/JPG/GIF/WebP/SVG…) and short videos into
#   colored terminal art. It auto-detects the best protocol (sixel / kitty /
#   iTerm2) and falls back to truecolor Unicode blocks otherwise.
#
#   Project page: https://github.com/hpjansson/chafa
#
#   This launcher gives you an interactive flow:
#     1. type the path or URL of an image (URLs require curl/wget)
#     2. pick output mode (auto / symbols / sixel / kitty / iterm)
#     3. pick size (defaults to current terminal size)
#     4. animated GIFs auto-loop until you hit Ctrl-C
#
#   Useful chafa flags (when running directly):
#     -f, --format MODE        symbols | sixels | kitty | iterm | ansi
#     -s, --size  WxH          target size in cells (e.g. 80x40, 0x40)
#     -c, --colors MODE        none | 2 | 8 | 16 | 240 | 256 | full
#     --symbols  CLASSES       e.g. block, ascii, braille, all
#     --fg-only / --bg-only    use foreground or background only
#     --duration SECS          stop animations after N seconds
#     --speed N                animation playback speed (default 1.0)
#     --threshold N            transparency cutoff (0..1)
#     -V, --version            print version + detected terminal capabilities
# examples:
#   chafa image.png
#   chafa -f sixels -s 100x40 photo.jpg          # sixel @ 100x40 cells
#   chafa --duration 5 anim.gif                  # play 5s of a GIF
#   chafa -c full --symbols block,space portrait.jpg
#   chafa -V                                     # show terminal capabilities

run() {
    local target fmt size dur="" cmd
    local term_cols term_rows
    term_cols=$(tput cols 2>/dev/null || echo 80)
    term_rows=$(tput lines 2>/dev/null || echo 24)

    echo "  Render an image / GIF / short video as terminal art."
    echo "  Local path or remote URL (chafa fetches via libcurl when built with it)."
    read -r -p "  Image: " target
    [ -z "$target" ] && return 0

    # Local path: tilde-expand and verify it exists.
    case "$target" in
        http://*|https://*|ftp://*) ;;  # URL - leave as-is
        *)
            target="${target/#\~/$HOME}"
            if [ ! -e "$target" ]; then
                echo "  not found: $target"
                return 1
            fi
            ;;
    esac

    echo
    echo "  Output mode:"
    echo "    [Enter]  auto-detect (best for your terminal)"
    echo "    s        symbols (Unicode blocks, works everywhere)"
    echo "    x        sixels  (xterm -ti vt340, foot, mlterm, wezterm)"
    echo "    k        kitty   (kitty graphics protocol)"
    echo "    i        iterm   (iTerm2 inline images)"
    echo "    a        ansi    (legacy 16-color)"
    read -r -p "  Mode: " fmt
    case "$fmt" in
        ''|auto) fmt="" ;;
        s)       fmt="symbols" ;;
        x)       fmt="sixels"  ;;
        k)       fmt="kitty"   ;;
        i)       fmt="iterm"   ;;
        a)       fmt="ansi"    ;;
        *)       echo "  unknown mode '$fmt'"; return 1 ;;
    esac

    read -r -p "  Size [WxH, default ${term_cols}x$((term_rows-2))]: " size
    size="${size:-${term_cols}x$((term_rows-2))}"

    # Animation duration only makes sense for GIFs/videos.
    case "${target,,}" in
        *.gif|*.webp|*.mp4|*.mov|*.webm)
            read -r -p "  Animation duration in seconds [Enter = loop]: " dur ;;
    esac

    cmd=$(printf 'chafa -s %q' "$size")
    [ -n "$fmt" ] && cmd+="$(printf ' -f %q' "$fmt")"
    [ -n "$dur" ] && cmd+="$(printf ' --duration %q' "$dur")"
    cmd+="$(printf ' %q' "$target")"

    run_traced "$cmd"
}
