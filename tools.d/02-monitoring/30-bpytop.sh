#!/usr/bin/env bash
# title:    bpytop
# desc:     Python predecessor of btop (same UI, lighter dependency)
# requires: bpytop
# install:  apt install bpytop
# tags:     cpu,memory,disk,network,interactive,python
# best:     yes
# doc: |
#   Python rewrite of bashtop, by the same author as btop. Slightly slower
#   than C++ btop but doesn't need a recent libstdc++ - useful when btop is
#   not yet packaged on the target distro.
#
#   Keys: same as btop (Esc menu · q quit · f filter · p/m sort by cpu/mem).
# examples:
#   bpytop
#   bpytop --debug                # write debug log to ~/.config/bpytop/error.log
#   bpytop --low-color            # for 256-color limited terminals

run() { bpytop; }
