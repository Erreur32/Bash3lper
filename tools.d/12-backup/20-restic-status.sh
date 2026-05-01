#!/usr/bin/env bash
# title:    restic status
# desc:     Snapshots, repo stats, integrity check (read-only)
# requires: restic
# install:  apt install restic
# cmd:      restic snapshots && restic stats
# tags:     backup,restic,snapshots,stats
# doc: |
#   Read-only inspection of a restic repository. The repo is located via
#   $RESTIC_REPOSITORY (or asked interactively); the password is taken
#   from $RESTIC_PASSWORD / $RESTIC_PASSWORD_FILE / restic's own prompt.
#
#   What it shows: snapshots list, cumulative size, raw vs. restore-size,
#   and a `restic check` integrity verification (no --read-data so it stays
#   fast - pass `full` at the prompt to opt into the long deep-read check).
# examples:
#   restic snapshots
#   restic stats latest
#   restic check
#   restic check --read-data       # slow: re-reads every blob

run() {
    local repo mode
    repo="${RESTIC_REPOSITORY-}"
    if [ -z "$repo" ]; then
        read -r -e -p "  RESTIC_REPOSITORY (e.g. /mnt/restic, sftp:user@host:/path): " repo
        [ -z "$repo" ] && return 1
        export RESTIC_REPOSITORY="$repo"
    fi
    echo "  Repo: $RESTIC_REPOSITORY"

    read -r -p "  Integrity check mode [quick/full/skip]: " mode
    mode="${mode:-quick}"

    run_traced "restic snapshots"
    run_traced "restic stats latest"
    case "$mode" in
        quick) run_traced "restic check" ;;
        full)  run_traced "restic check --read-data" ;;
        *)     echo "  skipping integrity check" ;;
    esac
}
