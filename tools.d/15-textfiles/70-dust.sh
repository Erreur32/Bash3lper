#!/usr/bin/env bash
# title:    dust
# desc:     Tree-shaped du, biggest first, no navigation needed
# requires: dust
# install:  apt install dust  ||  cargo install du-dust
# cmd:      dust -d 3 PATH
# tags:     disk,du,dust,report,size
# doc: |
#   Complement to ncdu: ncdu navigates, dust prints. Tree-shaped report,
#   sorted by size descending, with a colored bar showing each path's
#   share of its parent. Limit the depth so the output stays scannable.
#
#   Useful flags:
#     -d N            max depth (default unlimited)
#     -n N            top N entries per level (default 1 + bigger only)
#     -r              reverse: smallest first
#     -x              stay on one filesystem
#     -P              follow symlinks
#     -X PATTERN      ignore matching paths
#     --no-percent-bars  plain numbers
# examples:
#   dust -d 3 /var
#   dust -x /                  # rootfs only
#   dust -d 2 -X .git ~/dev
#   dust -r ~                  # smallest items first

run() {
    local path depth
    read -r -e -p "  Path [.]: " path
    path="${path:-.}"
    path="${path/#\~/$HOME}"
    read -r -p "  Max depth [3]: " depth
    depth="${depth:-3}"
    run_traced "$(printf 'dust -d %q -x %q' "$depth" "$path")"
}
