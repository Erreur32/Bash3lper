#!/usr/bin/env bash
# title:    viddy
# desc:     Modern `watch` - live diff highlighting, time-machine playback
# requires: bash
# install:  (bundled - bin/viddy, static x86-64 binary)
# cmd:      viddy -d -t -n 2 <command>
# tags:     monitoring,watch,viddy,live,diff,time-machine
# doc: |
#   Drop-in replacement for `watch` with three killer features:
#     • diff highlighting - changed bytes light up red/green
#     • time-machine     - pause and scroll back through every past frame
#     • pty mode         - works with curses programs (top, htop, …)
#
#   Project page: https://github.com/sachaos/viddy
#
#   This launcher prompts for the command and refresh interval, then runs:
#     viddy -d -t -n <interval> <command>
#
#   Useful viddy flags (when running directly):
#     -n, --interval SEC     refresh seconds (e.g. 0.5, 2, 30)
#     -d, --differences      highlight differences
#     -t, --no-title         drop title bar (more screen for the command)
#     -p, --pty              run command in a pty (curses apps)
#     -w, --unfold           don't wrap long lines
#     -b, --bell             beep when output changes
#     --no-shell             don't wrap command in `sh -c`
#
#   Time-machine keys (during playback):
#     Space      pause / resume
#     Shift+J/K  step back / forward in history
#     R          toggle reverse playback
#     S          toggle suspend
#     /          search through history
#     q          quit
# examples:
#   viddy date
#   viddy -d -n 0.5 'ss -tnH state established'
#   viddy -d -t 'systemctl --no-pager status nginx'
#   viddy -p -n 1 htop                          # pty mode for curses

# Resolve the viddy binary: prefer bundled bin/viddy when arch matches,
# fall back to whatever's on PATH, then point to the install hint.
_viddy_resolve() {
    local bundled="${BASH3LPER_ROOT}/bin/viddy"
    if [ -x "$bundled" ]; then
        # Bundled binary is x86-64; on other archs it'll fail with ENOEXEC.
        local arch; arch=$(uname -m)
        if [ "$arch" = "x86_64" ] || [ "$arch" = "amd64" ]; then
            echo "$bundled"; return 0
        fi
    fi
    if command -v viddy >/dev/null 2>&1; then
        command -v viddy; return 0
    fi
    return 1
}

run() {
    local viddy_bin cmd interval diff_flag
    if ! viddy_bin=$(_viddy_resolve); then
        echo "  bundled bin/viddy is x86-64 only, and no system viddy on \$PATH."
        echo "  Install the latest release for your arch:"
        echo "    https://github.com/sachaos/viddy/releases"
        return 1
    fi

    read -r -e -p "  Command to watch: " cmd
    [ -z "$cmd" ] && return 0

    read -r -p "  Refresh interval in seconds [2]: " interval
    interval="${interval:-2}"

    read -r -p "  Highlight differences? [Y/n]: " diff_flag
    [ "${diff_flag,,}" = "n" ] && diff_flag="" || diff_flag="-d"

    # `--no-shell` would prevent things like pipes/redirections from working,
    # so we leave the default shell wrapping on. %q hands the whole command to
    # viddy as one argument: pipes, ; and && run inside viddy, not in our eval.
    run_traced "$(printf '%q %s -t -n %q -- %q' "$viddy_bin" "$diff_flag" "$interval" "$cmd")"
}
