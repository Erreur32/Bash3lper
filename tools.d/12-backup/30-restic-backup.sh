#!/usr/bin/env bash
# title:    restic backup
# desc:     Create an encrypted snapshot (interactive)
# requires: restic
# install:  apt install restic
# cmd:      restic backup --tag NAME PATHS
# tags:     backup,restic,snapshot,encrypted
# doc: |
#   Creates a new restic snapshot. Encrypts and deduplicates the data
#   automatically. The repo must already exist (`restic init` once).
#
#   Workflow this entry runs:
#     1. read RESTIC_REPOSITORY (env or prompt)
#     2. read PATHS to back up (one per line, blank to finish)
#     3. read TAG (optional, helps identify snapshots later)
#     4. dry-run summary, then confirmation, then real backup
#
#   First-time setup (do once, by hand):
#     restic init --repo /mnt/restic
#     export RESTIC_PASSWORD_FILE=~/.config/restic.pwd  # 600 perms
# examples:
#   restic init --repo /mnt/restic
#   restic backup --tag pre-upgrade /etc /home
#   restic forget --keep-daily 7 --keep-weekly 4 --prune

run() {
    local repo paths=() p tag reply
    repo="${RESTIC_REPOSITORY-}"
    if [ -z "$repo" ]; then
        read -r -e -p "  RESTIC_REPOSITORY: " repo
        [ -z "$repo" ] && return 1
        export RESTIC_REPOSITORY="$repo"
    fi

    echo "  Paths to back up (one per line, empty line to finish):"
    while :; do
        read -r -e -p "  > " p
        [ -z "$p" ] && break
        p="${p/#\~/$HOME}"
        if [ ! -e "$p" ]; then
            echo "    skipped (not found): $p"; continue
        fi
        paths+=("$p")
    done
    [ "${#paths[@]}" -eq 0 ] && { echo "  no paths — cancelled"; return 0; }

    read -r -p "  Tag (optional): " tag
    local tag_arg=""
    [ -n "$tag" ] && tag_arg="--tag $(printf '%q' "$tag")"

    local quoted_paths=""
    for p in "${paths[@]}"; do quoted_paths+=" $(printf '%q' "$p")"; done

    echo
    run_traced "restic backup --dry-run --verbose ${tag_arg}${quoted_paths}"
    echo
    read -r -p "  Proceed with the real backup? [y/N]: " reply
    [ "${reply,,}" = "y" ] || { echo "  aborted"; return 0; }
    run_traced "restic backup ${tag_arg}${quoted_paths}"
}
