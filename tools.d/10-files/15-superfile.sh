#!/usr/bin/env bash
# title:    superfile (spf)
# desc:     Pretty modern TUI file manager with multi-pane & previews (Go)
# requires: spf
# install:  bash -c "$(curl -sLSf https://superfile.netlify.app/install.sh)"
# tags:     files,manager,interactive,modern,go,preview,tui
# doc: |
#   Eye-candy TUI written in Go (https://github.com/yorukot/superfile).
#   Multi-pane / multi-tab, sidebar with pinned dirs, image preview,
#   metadata panel, fuzzy search, git status, themes.
#
#   Install on Debian 12 (NOT in apt repos - choose ONE, no cargo needed):
#     • One-liner (prebuilt binary, drops in ~/.local/bin):
#         bash -c "$(curl -sLSf https://superfile.netlify.app/install.sh)"
#     • Manual prebuilt release (audit before running):
#         curl -L -o /tmp/spf.tgz \
#           https://github.com/yorukot/superfile/releases/latest/download/superfile-linux-amd64.tar.gz
#         tar -xzf /tmp/spf.tgz -C /tmp && sudo install -m755 /tmp/spf /usr/local/bin/spf
#     • Build from source: only if you already have Go ≥ 1.22
#         go install github.com/yorukot/superfile@latest
#
#   Movement: h j k l (or arrows)         g/G       top / bottom
#             Tab / Shift-Tab             switch panel
#             n / w                       new tab / close tab
#   Files:    space        select         a         select all
#             c / x / v    copy / cut / paste
#             d            delete         R         rename
#             D            move to trash  Ctrl-D    permanent delete
#   Sidebar:  s            toggle         p         pin / unpin
#   Other:    /            search         f         fuzzy find
#             ?            help           q         quit
#
#   Config:   ~/.config/superfile/         (theme, hotkeys, plugins)
# examples:
#   spf                              # current dir
#   spf /etc /var/log                # open multiple paths in tabs
#   spf --help                       # CLI flags
#   spf --print-last-dir /tmp/cwd    # quit-and-cd integration

run() {
    # superfile evolves quickly. When the binary is newer than the user's
    # config files, spf refuses to start with "missing fields: [...]".
    # Run a probe in non-interactive mode and, if missing fields are
    # detected, apply the official auto-fix once before launching.
    local probe
    probe=$(spf --help 2>&1 >/dev/null)  # cheap call, surfaces config errors
    if printf '%s' "$probe" | grep -q 'missing fields'; then
        echo "  superfile config out of date - running auto-fix…"
        spf --fix-config-file 2>&1 | sed 's/^/    /' || true
        spf --fix-hotkeys     2>&1 | sed 's/^/    /' || true
    fi
    spf
}
