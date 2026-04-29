#!/usr/bin/env bash
# title:    dpkg list
# desc:     All installed packages (paged)
# requires: dpkg-query
# install:  (system)
# tags:     packages,dpkg,debian,inventory
# doc: |
#   `dpkg -l` shows all packages; `dpkg-query -W` is more scriptable.
# examples:
#   dpkg -l | less
#   dpkg-query -W -f='${binary:Package}\n'        # names only
#   dpkg -L PACKAGE                                # files installed by pkg
#   dpkg -S /path/to/file                          # package owning a file
#   apt-mark showmanual                            # manually installed

run() { dpkg-query -W -f='${binary:Package}\n' | less; }
