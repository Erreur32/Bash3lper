#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bashelper_header
source "${SCRIPT_DIR}/bashelper_header"

# Curated package groups. Removed obsolete/inexistent packages from the
# original list: netdiag, chkconfig, nscd, discuss, logtail, bar, libcurl4,
# libpcre, ttylog (kept: ttyload). Duplicates merged.

PKG_MONITOR=(
    htop atop bashtop btop glances ncdu sysstat dstat collectl
    multitail lnav s-tui lm-sensors duf
)

PKG_NETWORK=(
    nload iftop nethogs bmon vnstat vnstati slurm iptraf-ng
    speedometer ttyload net-tools iproute2 dnsutils mtr-tiny
    traceroute nmap tcpdump
)

PKG_BUILD=(
    build-essential gcc git sqlite3 re2c
)

PKG_UTILS=(
    fd-find bat figlet at acct dialog whiptail jq curl wget
)

PKG_SECURITY=(
    fail2ban ufw lsof
)

confirm() {
    # $1 = prompt, default No
    local reply
    read -r -p "  $1 [y/N]: " reply
    [ "${reply:-}" = "y" ] || [ "${reply:-}" = "Y" ]
}

apt_install() {
    # Install a list of packages. Logs but does not abort on a missing one.
    echo -e "\n${YELLOW}  APT install: ${GRIS}$* ${NOC}\n"
    apt-get install -y "$@"
}

show_install_dep(){
    write_header
    write_header " Installation package "

    echo -e "\n${GRIS} --------- </> ---------- ${NOC}"
    echo -e "${ORANGE}  Monitoring${NOC}  : ${PKG_MONITOR[*]}"
    echo -e "${ORANGE}  Network   ${NOC}  : ${PKG_NETWORK[*]}"
    echo -e "${ORANGE}  Build     ${NOC}  : ${PKG_BUILD[*]}"
    echo -e "${ORANGE}  Utils     ${NOC}  : ${PKG_UTILS[*]}"
    echo -e "${ORANGE}  Security  ${NOC}  : ${PKG_SECURITY[*]}"
    echo -e "${GRIS} --------- </> ---------- ${NOC}\n"

    if ! confirm "Proceed with apt-get install?"; then
        echo "   ...bye"
        pause
        return 0
    fi

    confirm "Install Monitoring group?" && apt_install "${PKG_MONITOR[@]}"
    confirm "Install Network group?"    && apt_install "${PKG_NETWORK[@]}"
    confirm "Install Build group?"      && apt_install "${PKG_BUILD[@]}"
    confirm "Install Utils group?"      && apt_install "${PKG_UTILS[@]}"
    confirm "Install Security group?"   && apt_install "${PKG_SECURITY[@]}"

    echo -e "\n${GREEN}  Done.${NOC}"
    pause
}

show_install_dep
