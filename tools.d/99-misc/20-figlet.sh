#!/usr/bin/env bash
# title:    figlet
# desc:     ASCII-art text rendering with 380+ fonts (and optional lolcat)
# requires: figlet
# install:  apt install figlet
# cmd:      figlet -f FONT <text> [| lolcat]
# tags:     fun,ascii,banner,text,figlet,lolcat
# doc: |
#   Renders text as large ASCII art. Bash3lper auto-discovers fonts from:
#       /usr/share/figlet/         (system, ~30 fonts)
#       figlet-fonts/              (bundled with Bash3lper, 365 fonts)
#       ~/.figlet/                 (user-local, if present)
#
#   This launcher gives you an interactive flow:
#     1. type the text
#     2. choose a font (substring match, '?' = sample 30 fonts, 'l' = list all)
#     3. choose width (terminal cols by default)
#     4. optionally pipe through lolcat (rainbow colors)
#
#   Useful figlet flags (when running directly):
#     -f FONT          pick a font
#     -d DIR           extra font directory
#     -w COLS          output width
#     -c / -l / -r     center / left / right
#     -k               kerning (smush less)
#     -W               full width (no smushing)
#     -p / -n          paragraph mode / normal
#     -t               width = terminal width
#     figlet -I2       print figlet's font directory
#     showfigfonts     show every system font with a sample
# examples:
#   figlet "Hello"
#   figlet -f slant -c -w 120 "Banner"
#   figlet -d ./figlet-fonts -f "3D Diagonal" "Hi"
#   figlet "Hello" | lolcat
#   figlet -f banner -c "WARNING" | lolcat -a -d 2     # animated
#   toilet -f future -F border --gay "Hello"           # toilet alternative

# Build a list of "fontname<TAB>fontdir" from all known font directories.
_figlet_collect_fonts() {
    local d
    for d in /usr/share/figlet "${BASH3LPER_ROOT}/figlet-fonts" "$HOME/.figlet"; do
        [ -d "$d" ] || continue
        find "$d" -maxdepth 1 -type f -name '*.flf' 2>/dev/null
    done | sort -f
}

run() {
    local text font_query font_name font_dir width pipe_lol
    local -a fonts=()
    while IFS= read -r line; do fonts+=("$line"); done < <(_figlet_collect_fonts)
    local total="${#fonts[@]}"

    echo "  ${total} fonts available."
    read -r -p "  Text to render: " text
    [ -z "$text" ] && return 0

    echo
    echo "  Pick a font:"
    echo "    [Enter]  default 'standard'"
    echo "    SUBSTR   case-insensitive match (e.g. slant, 3d, big, banner)"
    echo "    ?        sample 30 random fonts"
    echo "    l        full list (paged)"
    read -r -p "  Font: " font_query

    case "$font_query" in
        '')
            font_name=standard
            font_dir=/usr/share/figlet
            ;;
        '?')
            local sample
            mapfile -t sample < <(printf '%s\n' "${fonts[@]}" | shuf -n 30)
            for fp in "${sample[@]}"; do
                local fn fd
                fn=$(basename "$fp" .flf)
                fd=$(dirname "$fp")
                echo "── $fn ──"
                figlet -d "$fd" -f "$fn" "Aa Zz 0123" 2>/dev/null
                echo
            done
            return 0
            ;;
        l|L)
            printf '%s\n' "${fonts[@]}" | sed 's|.*/||; s/\.flf$//' | sort -fu | less
            return 0
            ;;
        *)
            local match
            # Match the font name only, not its directory; an exact name wins
            # over a partial one ("big" is not "Big Money-ne").
            match=$(printf '%s\n' "${fonts[@]}" | FONT_QUERY="$font_query" awk '
                BEGIN { q = tolower(ENVIRON["FONT_QUERY"]) }
                { n = tolower($0); sub(/.*\//, "", n); sub(/\.flf$/, "", n) }
                n == q && exact == "" { exact = $0 }
                index(n, q) && part == "" { part = $0 }
                END { print (exact != "" ? exact : part) }')
            if [ -z "$match" ]; then
                echo "  no font matched '${font_query}'"
                return 1
            fi
            font_name=$(basename "$match" .flf)
            font_dir=$(dirname "$match")
            echo "  Using: ${font_name}  (${font_dir})"
            ;;
    esac

    read -r -p "  Width [terminal=$(tput cols 2>/dev/null || echo 80)]: " width
    width="${width:-$(tput cols 2>/dev/null || echo 80)}"

    if command -v lolcat >/dev/null 2>&1; then
        read -r -p "  Pipe through lolcat? [Y/n]: " pipe_lol
    else
        pipe_lol=n
    fi

    local cmd
    cmd=$(printf 'figlet -d %q -f %q -w %s %q' "$font_dir" "$font_name" "$width" "$text")
    if [ "${pipe_lol,,}" != "n" ] && command -v lolcat >/dev/null 2>&1; then
        cmd="${cmd} | lolcat"
    fi
    run_traced "$cmd"
}
