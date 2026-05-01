#!/usr/bin/env bash
# colors.sh - single source of truth for terminal colors.
# Auto-detects TTY: emits empty strings when stdout is not a terminal so logs
# and pipes stay clean.

if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ] && command -v tput >/dev/null 2>&1; then
    GREEN="$(tput setaf 2)"
    PINK="$(tput setaf 5)"
    BLUE="$(tput setaf 6)"
    RED="$(tput setaf 1)"
    YELLOW="$(tput setaf 3)"
    ORANGE1="$(tput setaf 166)"
    DIM="$(tput dim)"
    BOLD="$(tput bold)"
    REV="$(tput rev)"
    NOC="$(tput sgr0)"
else
    GREEN=""; PINK=""; BLUE=""; RED=""; YELLOW=""
    ORANGE1=""; DIM=""; BOLD=""; REV=""; NOC=""
fi
ORANGE="\e[38;5;202m"
GRIS="\e[38;5;8m"
NC="${NOC}"
RESET="${NOC}"
WHITE_ON_GREY="\e[100;97m"

export GREEN PINK BLUE RED YELLOW ORANGE ORANGE1 GRIS DIM BOLD REV
export NOC NC RESET WHITE_ON_GREY
