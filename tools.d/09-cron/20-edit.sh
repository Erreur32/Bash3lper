#!/usr/bin/env bash
# title:    Edit / manage crontab
# desc:     Edit, list or remove a user's crontab (interactive picker)
# requires: crontab
# install:  apt install cron
# tags:     cron,scheduling,edit,interactive
# doc: |
#   Interactive front-end for `crontab`:
#     1) edit          → crontab -u <user> -e   (uses $EDITOR, default vi)
#     2) list          → crontab -u <user> -l
#     3) remove (-r)   → asks for confirmation, private backup in ~/.bash3lper/
#   Lists candidate users (root + UID ≥ 1000 with a real shell).
# examples:
#   crontab -e                    # current user
#   crontab -u alice -e
#   crontab -u alice -l
#   crontab -u alice -r           # remove (DESTRUCTIVE)

run() {
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR C_OK C_BAD C_WARN
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'
        C_KEY=$'\e[38;5;39m'
        C_VAL=$'\e[38;5;255m'
        C_HR=$'\e[38;5;240m'
        C_OK=$'\e[38;5;46m'
        C_BAD=$'\e[38;5;196m'
        C_WARN=$'\e[38;5;226m'
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""
        C_OK=""; C_BAD=""; C_WARN=""
    fi
    local LINE; LINE="$(printf '%64s' '' | tr ' ' '─')"
    _hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    _hdr "🛠  Crontab manager"

    # Build user list: root + login users with real shell.
    mapfile -t users < <(
        echo root
        awk -F: '$3>=1000 && $7!="/usr/sbin/nologin" && $7!="/bin/false" {print $1}' /etc/passwd
    )

    printf "  ${C_KEY}Available users:${C_RST}\n"
    local i=1 u
    for u in "${users[@]}"; do
        local has=""
        if crontab -u "$u" -l >/dev/null 2>&1; then
            has="${C_OK}● has crontab${C_RST}"
        else
            has="${C_DIM}∅ empty${C_RST}"
        fi
        printf "   ${C_KEY}%2d${C_RST}) %-16s %s\n" "$i" "$u" "$has"
        i=$((i+1))
    done
    echo
    local sel; read -rp "  user # (or username) [Enter=root]: " sel
    sel="${sel:-1}"
    local user=""
    if [[ "$sel" =~ ^[0-9]+$ ]] && [ "$sel" -ge 1 ] && [ "$sel" -le "${#users[@]}" ]; then
        user="${users[$((sel-1))]}"
    elif id -u -- "$sel" >/dev/null 2>&1; then
        user="$sel"
    else
        printf "  ${C_BAD}✗ unknown user '%s'${C_RST}\n" "$sel"; return 1
    fi
    printf "  ${C_VAL}selected: %s${C_RST}\n" "$user"

    echo
    printf "  ${C_KEY}Action:${C_RST}\n"
    printf "   ${C_KEY}e${C_RST}) edit      ${C_DIM}(crontab -u %s -e)${C_RST}\n" "$user"
    printf "   ${C_KEY}l${C_RST}) list      ${C_DIM}(crontab -u %s -l)${C_RST}\n" "$user"
    printf "   ${C_KEY}r${C_RST}) remove    ${C_BAD}(DESTRUCTIVE - backup first)${C_RST}\n"
    printf "   ${C_KEY}q${C_RST}) cancel\n"
    local act; read -rp "  choice: " act

    case "$act" in
        e|E)
            : "${EDITOR:=vi}"
            VISUAL="$EDITOR" crontab -u "$user" -e
            printf "  ${C_OK}✓${C_RST} edit session closed\n"
            ;;
        l|L)
            echo
            crontab -u "$user" -l 2>/dev/null \
              | awk -v v="$C_VAL" -v c="$C_DIM" -v r="$C_RST" '
                  /^[[:space:]]*$/ {next}
                  /^[[:space:]]*#/ {printf "    %s%s%s\n", c,$0,r; next}
                  {printf "    %s%s%s\n", v,$0,r}'
            crontab -u "$user" -l >/dev/null 2>&1 \
                || printf "  ${C_DIM}(no crontab)${C_RST}\n"
            ;;
        r|R)
            # Private dir, not /tmp: a predictable world-readable name there
            # exposed the crontab (and allowed symlink tricks).
            local bdir="${BASH3LPER_HISTORY_DIR:-$HOME/.bash3lper}"
            local backup
            backup="${bdir}/crontab-${user}-$(date +%Y%m%d-%H%M%S).bak"
            # shellcheck disable=SC2174  # only $bdir itself needs to be 700
            mkdir -p -m 700 "$bdir"
            if (umask 077; crontab -u "$user" -l > "$backup") 2>/dev/null && [ -s "$backup" ]; then
                printf "  ${C_OK}✓${C_RST} backup saved: %s\n" "$backup"
            else
                rm -f "$backup"
                printf "  ${C_DIM}(nothing to back up)${C_RST}\n"
            fi
            local ok; read -rp "  type DELETE to confirm removal: " ok
            if [ "$ok" = "DELETE" ]; then
                crontab -u "$user" -r 2>/dev/null \
                    && printf "  ${C_OK}✓${C_RST} crontab removed for %s\n" "$user" \
                    || printf "  ${C_BAD}✗${C_RST} removal failed\n"
            else
                printf "  ${C_WARN}⚠ aborted${C_RST}\n"
            fi
            ;;
        ''|q|Q) printf "  ${C_DIM}cancelled${C_RST}\n" ;;
        *) printf "  ${C_BAD}✗ unknown action${C_RST}\n" ;;
    esac

    printf "\n${C_DIM}>>  press any key to return to the menu${C_RST}\n"
}
