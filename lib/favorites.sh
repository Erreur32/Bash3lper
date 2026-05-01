#!/usr/bin/env bash
# favorites.sh - pinned-tools support for Bash3lper.
#
# A favorite is a path under tools.d/ stored in
#   ${XDG_CONFIG_HOME:-$HOME/.config}/bash3lper/favorites
# one entry per line, format:  <category-dir>/<plugin-file>
# (e.g. "01-system/05-stats.sh"). Lines starting with `#` are ignored.

BASH3LPER_FAV_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/bash3lper/favorites"

# Convert an absolute plugin path back to its tools.d-relative form.
# Returns 1 if the path is not under BASH3LPER_TOOLS_DIR.
fav_relpath() {
    local abs="$1" base="${BASH3LPER_TOOLS_DIR%/}/"
    case "$abs" in
        "$base"*) printf '%s\n' "${abs#"$base"}"; return 0 ;;
    esac
    return 1
}

# Resolve a tools.d-relative path back to an absolute one. Returns 1 if the
# file no longer exists (e.g. plugin was renamed or deleted).
fav_abspath() {
    local rel="$1"
    local abs="${BASH3LPER_TOOLS_DIR%/}/$rel"
    [ -f "$abs" ] || return 1
    printf '%s\n' "$abs"
}

# True if the given absolute plugin path is currently pinned.
fav_is_pinned() {
    local rel; rel=$(fav_relpath "$1") || return 1
    [ -f "$BASH3LPER_FAV_FILE" ] || return 1
    grep -Fxq -- "$rel" "$BASH3LPER_FAV_FILE"
}

# Toggle pinned state. Echoes "added" or "removed" on stdout.
fav_toggle() {
    local rel; rel=$(fav_relpath "$1") || { echo "not-a-plugin"; return 1; }
    mkdir -p "$(dirname "$BASH3LPER_FAV_FILE")"
    : >> "$BASH3LPER_FAV_FILE"
    if grep -Fxq -- "$rel" "$BASH3LPER_FAV_FILE"; then
        # Remove the line atomically.
        local tmp; tmp=$(mktemp)
        grep -Fxv -- "$rel" "$BASH3LPER_FAV_FILE" > "$tmp"
        mv -- "$tmp" "$BASH3LPER_FAV_FILE"
        echo "removed"
    else
        printf '%s\n' "$rel" >> "$BASH3LPER_FAV_FILE"
        echo "added"
    fi
}

# Print every favorite as an absolute plugin path, in the order they appear
# in the file. Drops broken entries silently (renamed/removed plugins).
fav_list() {
    [ -f "$BASH3LPER_FAV_FILE" ] || return 0
    local line abs
    while IFS= read -r line; do
        case "$line" in ''|'#'*) continue ;; esac
        if abs=$(fav_abspath "$line"); then
            printf '%s\n' "$abs"
        fi
    done < "$BASH3LPER_FAV_FILE"
}

# Number of valid pinned tools (used to decide whether to show the menu).
fav_count() {
    fav_list | wc -l
}

export -f fav_relpath fav_abspath fav_is_pinned fav_toggle fav_list fav_count
