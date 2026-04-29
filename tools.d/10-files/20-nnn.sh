#!/usr/bin/env bash
# title:    nnn
# desc:     Tiny, blazing-fast vim-keys file manager
# requires: nnn
# install:  apt install nnn
# tags:     files,manager,interactive,minimal,vim
# doc: |
#   Single C binary, no dependencies, vim-style keys. Has plugins via env
#   variable NNN_PLUG. Quit-and-cd works if you source the bash hook.
#
#   Movement: h j k l (or arrows) · g/G top/bottom
#   Selection: SPACE select · m batch-mark · a select-all
#   Actions:   ! shell · e edit · o open-with · D details · . hidden
#              p archive · ; plugin menu · ? help
#   Quit:      q quit · ^Q quit-no-cd · 1-4 contexts
# examples:
#   nnn                          # default
#   nnn -e                       # text mode (no images)
#   nnn -d                       # detail mode
#   nnn -P f                     # launch plugin "f"
#   # Quit and cd into last dir (add to .bashrc):
#   #   source /usr/share/nnn/quitcd/quitcd.bash_zsh
#   #   alias n=n_quitcd

run() { nnn; }
