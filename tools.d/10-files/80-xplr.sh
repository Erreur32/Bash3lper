#!/usr/bin/env bash
# title:    xplr
# desc:     Hackable, minimal, fast Rust file manager with Lua config
# requires: xplr
# install:  (not packaged in Debian 13, prebuilt binary: see the Install section of the doc)
# tags:     files,manager,interactive,vim,rust,lua,hackable
# doc: |
#   Fully scriptable TUI written in Rust (https://github.com/sayanarijit/xplr).
#   Designed as a UI framework: every keymap, layout and node renderer is
#   defined in Lua, so you can extend it into a fuzzy file picker, a
#   bookmark manager, etc.
#
#   Install on Debian 12 (NOT in apt repos - choose ONE, no cargo needed):
#     • Prebuilt static binary (recommended, drops in /usr/local/bin):
#         curl -L -o /tmp/xplr.tgz \
#           https://github.com/sayanarijit/xplr/releases/latest/download/xplr-linux.tar.gz
#         tar -xzf /tmp/xplr.tgz -C /tmp && sudo install -m755 /tmp/xplr /usr/local/bin/xplr
#     • From source (only if you already have a Rust toolchain):
#         cargo install --locked xplr
#     Cargo on Debian 12 → only worth it if you already use Rust; for a
#     single binary, prefer the prebuilt release above.
#
#   Modes:    default · selection · search · filter · sort · action
#   Movement: h j k l   (or arrows)        gg / G    top / bottom
#             Enter / l                    enter dir
#             Backspace / h                go up
#   Files:    space        toggle select   v         visual select
#             c / m / d    copy / move / delete (via :action)
#             r            rename          .         toggle hidden
#   Search:   /            fuzzy           f         filter
#   Other:    :            command mode    ?         help
#             q            quit            Q         quit-and-print
#
#   Config:   ~/.config/xplr/init.lua          (Lua - full power)
#   Plugins:  https://github.com/sayanarijit/xplr/wiki
# examples:
#   xplr                          # current dir
#   xplr /etc                     # start in /etc
#   xplr --read-only              # safe browsing mode
#   # Quit-and-cd:
#   #   cd "$(xplr --print-pwd-as-result)"
#   # Fuzzy file picker:
#   #   nvim "$(xplr --print-result-as-json | jq -r '.[]')"

run() { xplr; }
