#!/usr/bin/env bash
# title:    Enable image preview
# desc:     Patch ranger rc.conf for chafa preview; verify yazi auto-detection
# requires: bash
# install:  apt install chafa ranger
# tags:     setup,images,preview,ranger,yazi,chafa
# doc: |
#   Both file managers can show inline image thumbnails in their preview
#   pane. They take different approaches:
#
#   • ranger  - needs two lines in ~/.config/ranger/rc.conf:
#                   set preview_images true
#                   set preview_images_method chafa
#               This wrapper adds them idempotently (creates rc.conf if
#               missing, makes a .bak before any change).
#
#   • yazi    - auto-detects the best protocol at startup (kitty graphics,
#               iTerm2, sixel, chafa fallback). Nothing to configure: if
#               your terminal supports any of those, image preview just
#               works. We just print the detected version and capabilities
#               so you know what to expect.
#
#   After running, open ranger or yazi and navigate onto an image - the
#   right-hand preview pane should render it.
# examples:
#   ranger --copy-config=rc            # generate a default rc.conf
#   yazi --version                     # check yazi version & build info
#   chafa -V                           # show chafa terminal capabilities

run() {
    local C_RST="" C_DIM="" C_OK="" C_WARN="" C_BAD="" C_HDR="" C_VAL=""
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'; C_HDR=$'\e[1;38;5;208m'
        C_OK=$'\e[38;5;46m'; C_WARN=$'\e[38;5;226m'; C_BAD=$'\e[38;5;196m'
        C_VAL=$'\e[38;5;255m'
    fi

    # ── ranger ──────────────────────────────────────────────────────────
    printf "\n${C_HDR}ranger${C_RST}\n"
    if command -v ranger >/dev/null 2>&1; then
        # Detect ranger version. `chafa` was added in 1.9.4 - earlier versions
        # crash hard ("ImgDisplayUnsupportedException") if you set it. We
        # therefore pick a method that the *running* ranger actually accepts.
        local rver rmajor rminor rpatch
        rver=$(ranger --version 2>/dev/null | awk '/^ranger version:/ {print $3; exit}')
        IFS=. read -r rmajor rminor rpatch <<<"${rver:-0.0.0}"
        rmajor=${rmajor:-0}; rminor=${rminor:-0}; rpatch=${rpatch:-0}

        # Pick the best method this ranger supports, given what's installed.
        # Priority: chafa (1.9.4+) → kitty (in kitty term) → ueberzug → w3m
        local method=""
        if [ "$rmajor" -gt 1 ] || \
           { [ "$rmajor" -eq 1 ] && [ "$rminor" -gt 9 ]; } || \
           { [ "$rmajor" -eq 1 ] && [ "$rminor" -eq 9 ] && [ "$rpatch" -ge 4 ]; }; then
            command -v chafa >/dev/null 2>&1 && method="chafa"
        fi
        if [ -z "$method" ] && [ "${TERM:-}" = "xterm-kitty" ]; then
            method="kitty"
        fi
        if [ -z "$method" ] && command -v ueberzug >/dev/null 2>&1; then
            method="ueberzug"
        fi
        if [ -z "$method" ] && command -v w3m >/dev/null 2>&1 \
           && dpkg -s w3m-img >/dev/null 2>&1; then
            method="w3m"
        fi

        if [ -z "$method" ]; then
            printf "  ${C_WARN}no usable image displayer for ranger ${rver}.${C_RST}\n"
            printf "  Install ${C_OK}ueberzug${C_RST} (apt install ueberzug)\n"
            printf "  or ${C_OK}w3m + w3m-img${C_RST} (apt install w3m w3m-img)\n"
            printf "  or upgrade ranger to ≥1.9.4 to use chafa.\n"
        else
            local rc_dir="${XDG_CONFIG_HOME:-$HOME/.config}/ranger"
            local rc="$rc_dir/rc.conf"
            mkdir -p "$rc_dir"

            if [ ! -f "$rc" ]; then
                printf "  ${C_DIM}rc.conf not found - generating defaults via 'ranger --copy-config=rc'${C_RST}\n"
                ranger --copy-config=rc >/dev/null 2>&1 || : > "$rc"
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
            printf "  ranger ${C_VAL}${rver}${C_RST} → method ${C_OK}${method}${C_RST}\n"
            _set_or_add preview_images        true
            _set_or_add preview_images_method "$method"

            if [ "$changed" = 1 ]; then
                printf "  ${C_OK}ranger configured.${C_RST} Restart ranger and select an image.\n"
            else
                printf "  ${C_DIM}nothing to do.${C_RST}\n"
            fi
        fi
    else
        printf "  ${C_WARN}ranger not installed${C_RST} - apt install ranger\n"
    fi

    # ── yazi ────────────────────────────────────────────────────────────
    printf "\n${C_HDR}yazi${C_RST}\n"
    if command -v yazi >/dev/null 2>&1; then
        local yv; yv=$(yazi --version 2>/dev/null | head -1)
        printf "  ${C_OK}detected${C_RST} ${yv}\n"
        printf "  ${C_DIM}Image preview is automatic - yazi picks the best${C_RST}\n"
        printf "  ${C_DIM}protocol (kitty/iTerm2/sixel) and falls back to chafa.${C_RST}\n"
    else
        printf "  ${C_WARN}yazi not installed${C_RST} - cargo install --locked yazi-fm yazi-cli\n"
    fi

    # ── Terminal capabilities ───────────────────────────────────────────
    printf "\n${C_HDR}Detected terminal capabilities (chafa -V)${C_RST}\n"
    if command -v chafa >/dev/null 2>&1; then
        chafa -V 2>/dev/null | sed -n '1,10p' | sed "s/^/  ${C_DIM}/;s/$/${C_RST}/"
    else
        printf "  ${C_WARN}chafa not installed${C_RST} - apt install chafa\n"
    fi
}
