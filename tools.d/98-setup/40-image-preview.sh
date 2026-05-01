#!/usr/bin/env bash
# title:    Enable image preview (ranger + yazi)
# desc:     Patch ranger rc.conf for chafa preview; verify yazi auto-detection
# requires: bash
# install:  apt install chafa ranger
# tags:     setup,images,preview,ranger,yazi,chafa
# doc: |
#   Both file managers can show inline image thumbnails in their preview
#   pane. They take different approaches:
#
#   • ranger  — needs two lines in ~/.config/ranger/rc.conf:
#                   set preview_images true
#                   set preview_images_method chafa
#               This wrapper adds them idempotently (creates rc.conf if
#               missing, makes a .bak before any change).
#
#   • yazi    — auto-detects the best protocol at startup (kitty graphics,
#               iTerm2, sixel, chafa fallback). Nothing to configure: if
#               your terminal supports any of those, image preview just
#               works. We just print the detected version and capabilities
#               so you know what to expect.
#
#   After running, open ranger or yazi and navigate onto an image — the
#   right-hand preview pane should render it.
# examples:
#   ranger --copy-config=rc            # generate a default rc.conf
#   yazi --version                     # check yazi version & build info
#   chafa -V                           # show chafa terminal capabilities

run() {
    local C_RST C_DIM C_OK C_WARN C_BAD C_HDR
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'; C_HDR=$'\e[1;38;5;208m'
        C_OK=$'\e[38;5;46m'; C_WARN=$'\e[38;5;226m'; C_BAD=$'\e[38;5;196m'
    fi

    if ! command -v chafa >/dev/null 2>&1; then
        printf "  ${C_BAD}chafa is not installed${C_RST} — run: apt install chafa\n"
        return 1
    fi

    # ── ranger ──────────────────────────────────────────────────────────
    printf "\n${C_HDR}ranger${C_RST}\n"
    if command -v ranger >/dev/null 2>&1; then
        local rc_dir="${XDG_CONFIG_HOME:-$HOME/.config}/ranger"
        local rc="$rc_dir/rc.conf"
        mkdir -p "$rc_dir"

        if [ ! -f "$rc" ]; then
            printf "  ${C_DIM}rc.conf not found — generating defaults via 'ranger --copy-config=rc'${C_RST}\n"
            ranger --copy-config=rc >/dev/null 2>&1 || {
                # Fallback: create an empty file so we can append.
                : > "$rc"
            }
        fi

        local changed=0 backup_done=0
        _set_or_add() {
            local key="$1" val="$2"
            if grep -qE "^[[:space:]]*set[[:space:]]+${key}\b" "$rc"; then
                if ! grep -qE "^[[:space:]]*set[[:space:]]+${key}[[:space:]]+${val}[[:space:]]*$" "$rc"; then
                    if [ "$backup_done" = 0 ]; then
                        cp -- "$rc" "${rc}.bak"
                        printf "  ${C_DIM}backup → ${rc}.bak${C_RST}\n"
                        backup_done=1
                    fi
                    sed -i -E "s|^[[:space:]]*set[[:space:]]+${key}\b.*|set ${key} ${val}|" "$rc"
                    printf "  ${C_OK}updated${C_RST} set ${key} ${val}\n"
                    changed=1
                else
                    printf "  ${C_DIM}already set${C_RST} set ${key} ${val}\n"
                fi
            else
                if [ "$backup_done" = 0 ] && [ -s "$rc" ]; then
                    cp -- "$rc" "${rc}.bak"
                    printf "  ${C_DIM}backup → ${rc}.bak${C_RST}\n"
                    backup_done=1
                fi
                printf '\n# Image preview (added by Bash3lper)\nset %s %s\n' \
                    "$key" "$val" >> "$rc"
                printf "  ${C_OK}added${C_RST} set ${key} ${val}\n"
                changed=1
            fi
        }
        _set_or_add preview_images        true
        _set_or_add preview_images_method chafa

        if [ "$changed" = 1 ]; then
            printf "  ${C_OK}ranger configured.${C_RST} Restart ranger and select an image.\n"
        else
            printf "  ${C_DIM}nothing to do.${C_RST}\n"
        fi
    else
        printf "  ${C_WARN}ranger not installed${C_RST} — apt install ranger\n"
    fi

    # ── yazi ────────────────────────────────────────────────────────────
    printf "\n${C_HDR}yazi${C_RST}\n"
    if command -v yazi >/dev/null 2>&1; then
        local yv; yv=$(yazi --version 2>/dev/null | head -1)
        printf "  ${C_OK}detected${C_RST} ${yv}\n"
        printf "  ${C_DIM}Image preview is automatic — yazi picks the best${C_RST}\n"
        printf "  ${C_DIM}protocol (kitty/iTerm2/sixel) and falls back to chafa.${C_RST}\n"
    else
        printf "  ${C_WARN}yazi not installed${C_RST} — cargo install --locked yazi-fm yazi-cli\n"
    fi

    # ── Terminal capabilities ───────────────────────────────────────────
    printf "\n${C_HDR}Detected terminal capabilities (chafa -V)${C_RST}\n"
    chafa -V 2>/dev/null | sed -n '1,10p' | sed "s/^/  ${C_DIM}/;s/$/${C_RST}/"
}
