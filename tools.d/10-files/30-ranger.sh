#!/usr/bin/env bash
# title:    ranger
# desc:     Three-pane vim-keys file manager with previews (Python)
# requires: ranger
# install:  apt install ranger
# tags:     files,manager,interactive,vim,preview,python
# doc: |
#   Three-column Miller layout: parent / current / preview. Strong preview
#   pipeline (text, images via w3m, archives, PDFs) and a powerful config
#   in ~/.config/ranger/.
#
#   Keys:    h j k l navigate     gg / G    top / bottom
#            f       fasd-like search       cd <path>
#            yy / dd / pp         yank / cut / paste
#            cw      rename                 :delete (or DD)
#            zh      toggle hidden          S         drop to shell
#            r       open with...           Q         quit
# examples:
#   ranger                          # current dir
#   ranger /etc                     # start in /etc
#   ranger --copy-config=all        # generate user config
#   # Quit-and-cd: alias r='ranger --choosedir=$HOME/.rangerdir; LASTDIR=$(cat $HOME/.rangerdir); cd "$LASTDIR"'

run() { ranger; }
