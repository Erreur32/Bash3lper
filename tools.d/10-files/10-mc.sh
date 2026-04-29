#!/usr/bin/env bash
# title:    Midnight Commander
# desc:     Two-pane orthodox file manager with built-in editor and shell
# requires: mc
# install:  apt install mc
# tags:     files,manager,interactive,classic,ftp,sftp
# doc: |
#   The classic Norton-Commander-style two-pane file manager. Built-in viewer,
#   editor (mcedit), shell, archive browsing, and VFS for FTP/SFTP/SMB.
#
#   Keys:    F1 help     F2 user menu     F3 view     F4 edit
#            F5 copy     F6 move/rename   F7 mkdir    F8 delete
#            F9 menu     F10 quit         Tab swap panels
#            Ctrl-O      drop to shell, Ctrl-O again returns
#            Ctrl-\      directory hotlist
#            Alt-?       find file
#   VFS:     /#sh:user@host/path        (sftp)
#            /#ftp:user@host/path       (ftp)
# examples:
#   mc                                  # current dir
#   mc /etc /var/log                    # set both panels at start
#   mc -b                               # black/white (over slow links)
#   mc -e file.txt                      # mcedit only
#   mcedit file                         # standalone editor
#   mcview file                         # standalone viewer

run() { mc; }
