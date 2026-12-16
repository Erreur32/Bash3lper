#!/usr/bin/env bash
# title:    unp
# desc:     Universal "unpack anything" - tar, zip, 7z, rar, deb, rpm, dmg, ...
# requires: unp
# install:  apt install unp
# cmd:      unp ARCHIVE [...]
# tags:     text,files,archive,extract,unp
# doc: |
#   Wrapper around dozens of extractors, picks the right one from the
#   filename. Companion to ouch (which also covers compression). Useful
#   when you don't remember whether it's `tar -xzf`, `unzip`, `7z x`,
#   `bsdtar`, `dpkg -x`, `unrar x`, ...
#
#   Pass several archives at once, unp extracts each into its own subdir.
#   `-u` upgrades the extractor list.
# examples:
#   unp pkg.deb
#   unp archive.tar.zst src.zip thing.7z      # several at once
#   unp -u                                    # show installed extractors

run() {
    local target
    read -r -e -p "  Archive(s) (space-separated, ~ ok, quote names with spaces): " target
    [ -z "$target" ] && return 0
    run_traced "unp -- $target"
}
