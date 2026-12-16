#!/usr/bin/env bash
# title:    About / Erreur32
# desc:     About the author + ANSI banners (erreur32 + echosystem)
# requires: bash
# install:  (built-in)
# tags:     about,info,banner,easter
# doc: |
#   Prints the project's two ANSI-art banners plus a short bio:
#   erreur32.txt → top, the echosystem.fr ban → bottom, with the about text
#   sandwiched between. Resilient: if either file is missing, the entry
#   prints what's available and notes what's missing.
# examples:
#   cat erreur32.txt
#   cat echo-ban.txt

run() {
    local C_RST="" C_DIM="" C_HDR="" C_VAL="" C_OK="" C_HR=""
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'   # orange bold
        C_VAL=$'\e[38;5;255m'     # bright white
        C_OK=$'\e[38;5;46m'       # green
        C_HR=$'\e[38;5;240m'      # grey rule
    fi
    local LINE; LINE="$(printf '%64s' '' | tr ' ' '─')"
    local root="${BASH3LPER_ROOT}"

    clear

    if [ -r "$root/erreur32.txt" ]; then
        cat "$root/erreur32.txt"
    fi

    printf '\n%s%s%s\n' "$C_HR" "$LINE" "$C_RST"
    printf '%s  À propos%s\n' "$C_HDR" "$C_RST"
    printf '%s%s%s\n' "$C_HR" "$LINE" "$C_RST"
    cat <<EOF

  ${C_VAL}Passionné d'outils freeware et de l'Open Source.${C_RST}

  Je regroupe sur ${C_OK}echosystem.fr${C_RST} quelques aides / tips / info
  autour de Debian avec des scripts, des projets suivis et de
  l'actualité numérique via RSS.

  Retrouve mes projets sur le ${C_OK}GIT Echo'System'${C_RST} (gogs / git).

  ${C_DIM}Alias :${C_RST} ${C_VAL}Erreur32${C_RST} pour le code · ${C_VAL}Alien32${C_RST} pour le game
  J'aime apprendre et découvrir tout en fragant des zombies :p

  ${C_DIM}Plutôt orienté sysadmin - un Gnu root qui aime jouer avec son Unix.
  Quoi, vous avez dit un Nolife G33k ?${C_RST}

  ${C_HDR}🅴🆁🆁🅴🆄🆁32${C_RST}   ${C_DIM}- "Je s'appel root"${C_RST}

  ${C_DIM}"Je ne suis pas asocial, Je ne suis juste pas orienté utilisateur."${C_RST}
  ${C_OK}https://echosystem.fr/erreur32${C_RST}

EOF

    if [ -r "$root/echo-ban.txt" ]; then
        cat "$root/echo-ban.txt"
    fi

    printf '\n%s%s%s\n' "$C_HR" "$LINE" "$C_RST"
}
