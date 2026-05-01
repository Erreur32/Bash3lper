#!/usr/bin/env bash
# title:    yazi
# desc:     Modern Rust file manager with image preview & async I/O
# requires: yazi
# install:  curl -fsSL https://github.com/sxyazi/yazi/releases/latest/download/yazi-x86_64-unknown-linux-musl.zip -o /tmp/yazi.zip && sudo unzip -j -o /tmp/yazi.zip 'yazi-x86_64-unknown-linux-musl/yazi' 'yazi-x86_64-unknown-linux-musl/ya' -d /usr/local/bin && sudo chmod +x /usr/local/bin/yazi /usr/local/bin/ya && rm /tmp/yazi.zip
# tags:     files,manager,interactive,vim,preview,rust,async
# best:     yes
# doc: |
#   The current "best of breed" terminal file manager: image previews
#   (kitty/iTerm2 graphics protocol or sixel), async everything, plugin
#   system in Lua, vim-like keys.
#
#   Keys:    h j k l        navigate
#            <space>        select         v        toggle visual
#            y / x / p / d  yank / cut / paste / delete
#            f              find           /        search
#            ;              command        :        shell
#            t              new tab        Tab/T    next/prev tab
#            q              quit           Q        quit (no cd)
# examples:
#   yazi                       # default
#   yazi --cwd-file /tmp/cwd   # quit-and-cd
#   ya pack -a yazi-rs/plugins/full-border  # plugin install (cli)

run() { yazi; }
