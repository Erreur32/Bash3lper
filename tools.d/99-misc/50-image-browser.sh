#!/usr/bin/env bash
# title:    Image browser
# desc:     TUI image gallery - fuzzy filename search with live chafa preview
# requires: fzf chafa
# install:  apt install fzf chafa
# tags:     fun,images,tui,browser,fzf,chafa
# doc: |
#   Lightweight gallery for any directory of pictures. Left pane = fuzzy-
#   searchable list of images, right pane = live chafa preview, Enter to
#   open the selected image fullscreen, q to leave the fullscreen view, Esc
#   to quit the browser.
#
#   Why this and not a full file manager?
#   • zero config - works as soon as fzf and chafa are installed
#   • works over SSH on minimal terminals (chafa falls back to Unicode
#     blocks in the preview pane and to sixels/kitty in fullscreen if
#     your terminal supports it)
#   • respects symlinks and globs PNG/JPG/GIF/WebP/BMP/SVG/TIFF
#
#   Power-user keys inside fzf:
#     ↑ ↓ / Ctrl-J Ctrl-K   move
#     Tab                   multi-select (then Enter to slideshow them)
#     Ctrl-/                toggle preview pane
#     Ctrl-R                refresh listing
# examples:
#   fzf --preview 'chafa -f symbols -s 80x40 {}'   # raw equivalent
#   chafa -f sixels image.png                       # one-shot render
#   timg --grid=4x4 dir/                            # alternative: timg grid

# Find image files under a directory (max 4 levels deep), printing relative
# paths so the fzf list stays readable.
_imgbrowse_find() {
    local root="$1"
    find -L "$root" -maxdepth 4 -type f \( \
            -iname '*.png'  -o -iname '*.jpg'  -o -iname '*.jpeg' \
         -o -iname '*.gif'  -o -iname '*.webp' -o -iname '*.bmp'  \
         -o -iname '*.svg'  -o -iname '*.tif'  -o -iname '*.tiff' \
        \) 2>/dev/null | sort
}

run() {
    local dir reply selected lines

    # Default to $PWD; offer ~/Pictures if it exists.
    local default="$PWD"
    [ -d "$HOME/Pictures" ] && default="$HOME/Pictures"
    read -r -e -p "  Directory [${default}]: " dir
    dir="${dir:-$default}"
    dir="${dir/#\~/$HOME}"
    if [ ! -d "$dir" ]; then
        echo "  not a directory: $dir"
        return 1
    fi

    # No `| head | grep -q` here: with pipefail, SIGPIPE on a big tree read as
    # "no images". Capture the first hit instead.
    if [ -z "$(_imgbrowse_find "$dir" | head -1)" ]; then
        echo "  no images found under: $dir"
        return 0
    fi

    # `chafa -f symbols` works in every terminal (no sixel needed inside the
    # fzf preview pane). Sizes use fzf-exported preview dimensions.
    local preview='chafa -f symbols --animate=off -s "${FZF_PREVIEW_COLUMNS:-60}x${FZF_PREVIEW_LINES:-30}" -- {}'

    while :; do
        # Multi-select with Tab; Enter returns one or many newline-separated paths.
        selected=$(_imgbrowse_find "$dir" \
            | fzf --multi \
                  --prompt="img> " \
                  --header="Tab=multi-select  Enter=view  Esc=quit  Ctrl-/=toggle preview" \
                  --preview="$preview" \
                  --preview-window=right:60%:wrap)
        # Esc / Ctrl-C → exit cleanly.
        [ -z "$selected" ] && return 0

        # Slideshow the selection in fullscreen - chafa picks the best protocol
        # automatically (sixel/kitty/iterm) and falls back to symbols.
        clear
        local f
        while IFS= read -r f; do
            [ -z "$f" ] && continue
            printf '\033[1;38;5;39m%s\033[0m\n' "$f"
            chafa -s "$(tput cols)x$(($(tput lines)-3))" -- "$f" || true
            echo
            printf '  \033[2m[Enter] next   [q] back to browser\033[0m '
            IFS= read -rsn1 reply
            [ "$reply" = "q" ] && break
            clear
        done <<< "$selected"
    done
}
