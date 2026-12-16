#!/usr/bin/env bash
# title:    Install modern Unix
# desc:     One-shot install of bat, eza, fd, ripgrep, fzf, tldr, dust, hyperfine, …
# requires: apt-get
# install:  (built-in)
# tags:     setup,modern,bulk-install,modern-unix
# doc: |
#   Curated bulk-install for the "modern Unix" pack. Pulls everything
#   that's available on Debian/Ubuntu via apt:
#     bat eza fd-find ripgrep fzf tealdeer du-dust duf hyperfine zoxide btop btm procs stress-ng fio iperf3
#
#   Then drops symlinks for the Debian-renamed binaries into ~/.local/bin
#   so the upstream names work (`bat` instead of `batcat`, `fd` instead of `fdfind`).
#   ~/.local/bin must be in your PATH for those symlinks to take effect - most
#   distros add it automatically; if not, add this to ~/.bashrc:
#       export PATH="$HOME/.local/bin:$PATH"
#
#   Tools NOT in apt (gping, ouch, dog, xh, procs, bandwhich) need to be
#   pulled separately from their GitHub releases or via cargo. Each tool's
#   entry in Bash3lper carries its own install hint.
# examples:
#   apt install bat eza fd-find ripgrep fzf tealdeer du-dust hyperfine btop
#   ln -sf /usr/bin/batcat ~/.local/bin/bat
#   ln -sf /usr/bin/fdfind ~/.local/bin/fd

run() {
    if ! command -v apt-get >/dev/null 2>&1; then
        echo "  This installer is APT-based. On non-Debian systems, install"
        echo "  the equivalents through your package manager."
        return 1
    fi
    if [ "$(id -u)" -ne 0 ]; then
        echo "  Re-run with sudo (apt-get needs root)."
        return 1
    fi

    local pkgs=(
        bat eza fd-find ripgrep fzf tealdeer du-dust duf
        hyperfine zoxide btop btm procs
        stress-ng fio iperf3
    )

    echo "  About to install:"
    printf "    %s\n" "${pkgs[@]}"
    echo
    read -r -p "  Proceed? [Y/n]: " reply
    [ "${reply,,}" = "n" ] && { echo "  aborted"; return 0; }

    apt-get update
    # Use --no-install-recommends to keep the install lean.
    apt-get install -y --no-install-recommends "${pkgs[@]}" || {
        echo "  Some packages may not exist on this Debian release - check the log above."
    }

    # Debian binary-rename quirks → expose upstream names.
    local user_home; user_home="$(getent passwd "${SUDO_USER:-$USER}" | cut -d: -f6)"
    [ -z "$user_home" ] && user_home="$HOME"
    install -d -o "${SUDO_USER:-$USER}" -g "${SUDO_USER:-$USER}" "$user_home/.local/bin" 2>/dev/null \
        || mkdir -p "$user_home/.local/bin"
    [ -x /usr/bin/batcat ] && ln -sf /usr/bin/batcat "$user_home/.local/bin/bat"
    [ -x /usr/bin/fdfind ] && ln -sf /usr/bin/fdfind "$user_home/.local/bin/fd"

    echo
    echo "  Done. Restart your shell so the new commands and symlinks take effect."
    echo "  If 'bat' or 'fd' still aren't found, ensure ~/.local/bin is on your PATH."
}
