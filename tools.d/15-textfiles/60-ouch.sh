#!/usr/bin/env bash
# title:    ouch
# desc:     Compress / extract any format (tar, zip, 7z, gz, zst, …) one CLI
# requires: ouch
# install:  curl -fsSL https://github.com/ouch-org/ouch/releases/latest/download/ouch-x86_64-unknown-linux-gnu.tar.gz | sudo tar -xzf - -C /usr/local/bin --strip-components=1 --wildcards '*/ouch' && sudo chmod +x /usr/local/bin/ouch
# cmd:      ouch decompress|compress FILE
# tags:     text,files,archive,compress,extract,ouch
# doc: |
#   One CLI for every archive format. Auto-detects on decompress, picks
#   format from extension on compress. Supports: .tar .zip .7z .rar
#   .gz .bz2 .xz .zst .lz4 .lzma and any combination of those.
#
#   Subcommands (also aliased: d, c, l):
#     decompress FILE...    extract one or many archives
#     compress FILES OUT    create OUT from FILES (format from OUT extension)
#     list FILE             list archive contents without extracting
# examples:
#   ouch decompress backup.tar.zst
#   ouch d *.zip
#   ouch compress src/ out.tar.zst
#   ouch list big.7z

run() {
    local action target out
    echo "  Action: [d] decompress  [c] compress  [l] list"
    read -r -p "  Pick [d]: " action
    action="${action:-d}"

    case "$action" in
        d|decompress)
            read -r -e -p "  Archive(s) (space-separated, quote names with spaces): " target
            [ -z "$target" ] && return 0
            run_traced "ouch decompress -- $target"
            ;;
        c|compress)
            read -r -e -p "  Source files/dirs (quote names with spaces): " target
            [ -z "$target" ] && return 0
            read -r -e -p "  Output (e.g. out.tar.zst): " out
            [ -z "$out" ] && return 0
            run_traced "$(printf 'ouch compress -- %s %q' "$target" "$out")"
            ;;
        l|list)
            read -r -e -p "  Archive: " target
            [ -z "$target" ] && return 0
            run_traced "$(printf 'ouch list -- %q' "$target")"
            ;;
        *)
            echo "  unknown action"; return 1 ;;
    esac
}
