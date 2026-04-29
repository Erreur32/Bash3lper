#!/usr/bin/env bash
# title:    lolcat
# desc:     Rainbow-color any input. Pipe stdin through it for instant joy.
# requires: lolcat
# install:  apt install lolcat
# cmd:      <something> | lolcat
# tags:     fun,color,rainbow,pipe
# doc: |
#   Reads stdin, writes the same content with a rainbow gradient. Pairs
#   especially well with figlet, fortune and cowsay.
#
#   Useful flags:
#     -p N       spread (color length, default 3.0)
#     -F N       frequency (default 0.1; smaller = wider rainbow)
#     -S N       seed for deterministic colors
#     -a         animate (simulated typing of colors)
#     -d N       duration of animation (in 'n' frames)
#     -t         truecolor (24-bit) — needs a 24-bit terminal
#     -f         force coloring even when not on a TTY
# examples:
#   echo "Hello" | lolcat
#   ls --color=always | lolcat
#   figlet -f slant "Yay" | lolcat -a -d 1
#   fortune | cowsay | lolcat
#   uname -a | lolcat -F 0.3 -p 2
#   curl -s https://api.github.com | jq . | lolcat -t

run() {
    local text cmd
    read -r -p "  Text (or 'cmd:<command>' to colorize a command output): " text
    [ -z "$text" ] && return 0
    case "$text" in
        cmd:*) cmd="${text#cmd:} | lolcat" ;;
        *)     cmd=$(printf 'echo %q | lolcat' "$text") ;;
    esac
    run_traced "$cmd"
}
