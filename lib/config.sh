#!/usr/bin/env bash
# config.sh - load ~/.config/bash3lper/config (KEY=value).
# Only knobs the user has explicitly set are honored; everything else stays at
# its sensible auto-detected default.
#
# Recognized keys (all optional):
#   BASH3LPER_IFACE=ens3            # force network interface
#   BASH3LPER_PING_HOSTS="8.8.8.8 1.1.1.1"
#   BASH3LPER_NO_BANNER=1           # disable ASCII banner
#   BASH3LPER_HISTORY_DIR=~/.bash3lper

BASH3LPER_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/bash3lper"
BASH3LPER_CONFIG_FILE="${BASH3LPER_CONFIG_DIR}/config"

bash3lper_load_config() {
    [ -r "$BASH3LPER_CONFIG_FILE" ] || return 0
    # shellcheck disable=SC1090
    while IFS= read -r line; do
        # Skip blanks/comments. Accept KEY=VALUE only.
        case "$line" in
            ''|\#*) continue ;;
        esac
        case "$line" in
            BASH3LPER_*=*)
                local key="${line%%=*}"
                local val="${line#*=}"
                # Strip optional surrounding quotes.
                val="${val%\"}"; val="${val#\"}"
                val="${val%\'}"; val="${val#\'}"
                # Expand a leading ~ (the stub suggests ~/.bash3lper): without
                # this, mkdir would create a literal "~" directory in $PWD.
                # shellcheck disable=SC2088  # the literal ~ is matched on purpose
                case "$val" in
                    '~')   val="$HOME" ;;
                    '~/'*) val="${HOME}/${val#\~/}" ;;
                esac
                # Only set if the user has not exported it via env already.
                if [ -z "${!key-}" ]; then
                    export "$key=$val"
                fi
                ;;
        esac
    done < "$BASH3LPER_CONFIG_FILE"
}

# Create a stub config file with documented defaults if absent.
bash3lper_init_config() {
    [ -e "$BASH3LPER_CONFIG_FILE" ] && return 0
    mkdir -p "$BASH3LPER_CONFIG_DIR" 2>/dev/null || return 0
    cat > "$BASH3LPER_CONFIG_FILE" <<'EOF'
# Bash3lper configuration. Uncomment to override auto-detected defaults.
# BASH3LPER_IFACE=ens3
# BASH3LPER_PING_HOSTS="8.8.8.8 1.1.1.1"
# BASH3LPER_NO_BANNER=1
# BASH3LPER_HISTORY_DIR=~/.bash3lper
EOF
}

export -f bash3lper_load_config bash3lper_init_config
