#!/usr/bin/env bash
# title:    tar.zst snapshot
# desc:     Quick compressed archive of a directory (zstd)
# requires: tar zstd
# install:  apt install tar zstd
# cmd:      tar --zstd -cpf NAME.tar.zst PATH
# tags:     backup,tar,zstd,snapshot,quick
# doc: |
#   For "I'm about to do something risky and want a one-shot rollback"
#   moments. Compresses with zstd (fast, modern, tar-native via --zstd),
#   preserves perms/xattrs/ACLs (--xattrs --acls -p).
#
#   Default destination: /var/backups/bash3lper/<basename>-YYYYmmdd-HHMMSS.tar.zst
#   The archive is private (umask 077): a snapshot of /etc holds /etc/shadow.
#   Override the directory by typing a different path at the prompt.
# examples:
#   tar --zstd --xattrs --acls -cpf snap.tar.zst /etc
#   tar --zstd -tf snap.tar.zst | head            # peek
#   tar --zstd -xpf snap.tar.zst -C /tmp/restore  # extract

run() {
    local src dst_dir name out reply
    read -r -e -p "  Path to snapshot: " src
    [ -z "$src" ] && return 1
    src="${src/#\~/$HOME}"
    if [ ! -e "$src" ]; then
        echo "  not found: $src"; return 1
    fi

    # Private archive and dir: a snapshot of /etc holds /etc/shadow, and a
    # world-writable /tmp default let anyone read it or pre-create the dir.
    umask 077
    read -r -e -p "  Output dir [/var/backups/bash3lper]: " dst_dir
    dst_dir="${dst_dir:-/var/backups/bash3lper}"
    dst_dir="${dst_dir/#\~/$HOME}"
    mkdir -p "$dst_dir" || { echo "  cannot create $dst_dir"; return 1; }

    name="$(basename "$src")-$(date +%Y%m%d-%H%M%S).tar.zst"
    out="$dst_dir/$name"

    echo "  Source : $src"
    echo "  Output : $out"
    read -r -p "  Proceed? [Y/n]: " reply
    [ "${reply,,}" = "n" ] && { echo "  aborted"; return 0; }

    run_traced "$(printf 'tar --zstd --xattrs --acls -cpf %q %q' "$out" "$src")"
    if [ -f "$out" ]; then
        local sz; sz=$(du -h "$out" | awk '{print $1}')
        echo "  Wrote $out ($sz)"
    fi
}
