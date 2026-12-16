#!/usr/bin/env bash
# title:    rclone remotes
# desc:     Configured remotes with type and a usage hint
# requires: rclone
# install:  apt install rclone
# cmd:      rclone listremotes --long
# tags:     backup,rclone,cloud,sync
# doc: |
#   Prints every remote configured in ~/.config/rclone/rclone.conf with
#   its backend type. Then, for each remote, runs a quick `rclone about`
#   to surface free/used quota when the backend supports it.
#
#   First-time setup (interactive wizard):  rclone config
#
#   Useful rclone commands:
#     rclone ls REMOTE:path
#     rclone copy LOCAL/  REMOTE:path/      # one-way copy
#     rclone sync LOCAL/  REMOTE:path/      # mirror (deletes too)
#     rclone mount REMOTE:path /mnt/x       # FUSE mount
#     rclone check LOCAL/ REMOTE:path/      # diff
# examples:
#   rclone listremotes --long
#   rclone about REMOTE:
#   rclone config

run() {
    local remotes line name type
    remotes=$(rclone listremotes --long 2>/dev/null)
    if [ -z "$remotes" ]; then
        echo "  No remote configured. Run: rclone config"
        return 0
    fi

    printf "%-24s %s\n" "REMOTE" "TYPE"
    printf '%s\n' "$remotes"
    echo

    while IFS= read -r line; do
        # `rclone listremotes --long` prints "name: type"
        name="${line%%:*}"
        type=$(echo "$line" | awk '{print $NF}')
        [ -z "$name" ] && continue
        echo "── ${name}: (${type}) ──"
        # Bounded: an unreachable remote used to hang here for minutes.
        timeout 30 rclone about --contimeout 10s "${name}:" 2>/dev/null \
            || echo "  (no answer in 30s, or about not supported by ${type})"
        echo
    done <<<"$remotes"
}
