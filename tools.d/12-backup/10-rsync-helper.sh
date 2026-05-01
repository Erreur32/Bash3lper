#!/usr/bin/env bash
# title:    rsync helper
# desc:     Mirror a directory with sane presets (excludes, archive mode, dry-run)
# requires: rsync
# install:  apt install rsync
# cmd:      rsync -aHAXxv --info=progress2 SRC DST
# tags:     backup,rsync,sync,mirror
# best:     yes
# doc: |
#   Interactive wrapper around rsync with three presets:
#     • home    — copies $HOME, skips ~/.cache, ~/snap, ~/.local/share/Trash
#     • etc     — copies /etc, preserving xattrs/ACLs (needs root for full read)
#     • custom  — you type the source path and we apply the standard preset
#
#   Always asks for confirmation before the destructive run, with a
#   mandatory dry-run shown first (the same command + `-n`). Common flags:
#     -a    archive (recursion + symlinks + perms + times + group + owner)
#     -H    preserve hardlinks      -A xattrs   -X ACLs   -x stay on FS
#     --delete         delete files in DST that no longer exist in SRC
#     --info=progress2 single global progress bar
# examples:
#   rsync -aHAXxv --info=progress2 ~/ /mnt/backup/
#   rsync -aHAXxv --delete /etc/ /mnt/backup/etc/
#   rsync -aHAXxv -e 'ssh -p 22' /var/www/ user@host:/srv/www/

run() {
    local preset src dst delete reply
    echo "  Presets: [h] ~/   [e] /etc/   [c] custom"
    read -r -p "  Pick: " preset
    case "${preset,,}" in
        h)
            src="$HOME/"
            local excludes=(--exclude='.cache/' --exclude='.local/share/Trash/' \
                            --exclude='snap/' --exclude='.mozilla/firefox/*/cache2/')
            ;;
        e) src="/etc/"; local excludes=() ;;
        c)
            read -r -e -p "  Source path: " src
            [ -z "$src" ] && return 1
            src="${src/#\~/$HOME}"
            [ -d "$src" ] || { echo "  not a directory: $src"; return 1; }
            [[ "$src" != */ ]] && src="${src}/"
            local excludes=()
            ;;
        *)  echo "  cancelled"; return 0 ;;
    esac

    read -r -e -p "  Destination (must end with /): " dst
    [ -z "$dst" ] && { echo "  cancelled"; return 0; }
    dst="${dst/#\~/$HOME}"
    [[ "$dst" != */ ]] && dst="${dst}/"

    read -r -p "  Mirror mode (--delete files removed from source)? [y/N]: " delete
    local delete_flag=""
    [ "${delete,,}" = "y" ] && delete_flag="--delete"

    local base_cmd
    base_cmd=$(printf 'rsync -aHAXxv --info=progress2 %s' "$delete_flag")
    for e in "${excludes[@]}"; do base_cmd+=" $(printf '%q' "$e")"; done
    local dry_cmd="${base_cmd} -n $(printf '%q %q' "$src" "$dst")"
    local run_cmd="${base_cmd} $(printf '%q %q' "$src" "$dst")"

    echo
    echo "  Dry-run first (no changes will be written):"
    run_traced "$dry_cmd"
    echo
    read -r -p "  Proceed with the real copy? [y/N]: " reply
    [ "${reply,,}" = "y" ] || { echo "  aborted"; return 0; }
    run_traced "$run_cmd"
}
