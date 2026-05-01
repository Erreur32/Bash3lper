#!/usr/bin/env bash
# title:    unattended-upgrades audit
# desc:     Check + tune Debian/Ubuntu auto-security-updates (50unattended-upgrades, 20auto-upgrades)
# requires: dpkg-query
# install:  (built-in)
# cmd:      apt install unattended-upgrades && dpkg-reconfigure unattended-upgrades
# tags:     security,apt,auto-update,hardening,debian
# doc: |
#   Two questions this answers:
#     1. Is unattended-upgrades installed and actually running?
#     2. Is its config sensible (security-only, mail on change, auto-reboot
#        window, third-party origins included if you use any)?
#
#   Files audited:
#     /etc/apt/apt.conf.d/20auto-upgrades        - the timer toggle
#     /etc/apt/apt.conf.d/50unattended-upgrades  - the policy
#     systemd timer:  apt-daily.timer + apt-daily-upgrade.timer
#
#   Recommended directives (tune to taste):
#     Origins-Pattern - keep Debian-Security; add third-party `origin=` lines
#                       only for vendors you trust (Docker, Tailscale, ...).
#     Mail / MailReport "on-change"  - notify only when something happened.
#     Remove-Unused-Dependencies "true"   - keep system clean.
#     Automatic-Reboot "true" + Automatic-Reboot-Time "HH:MM" - reboot when
#                       a kernel/libc upgrade requires it (off-hours).
#     SyslogEnable "true"   - audit trail in journalctl -u unattended-upgrades.
#
#   This plugin is read-only. To install / reconfigure it offers the canonical
#   commands at the end.
# examples:
#   sudo apt install unattended-upgrades apt-listchanges
#   sudo dpkg-reconfigure -plow unattended-upgrades
#   sudo unattended-upgrade --dry-run --debug
#   systemctl status apt-daily.timer apt-daily-upgrade.timer

_uu_present() { dpkg-query -W -f='${Status}' unattended-upgrades 2>/dev/null | grep -q 'install ok installed'; }

_uu_directive() {
    # $1 = directive name, $2 = file. Prints the value (without quotes) or empty.
    local key="$1" file="$2"
    [ -r "$file" ] || return
    grep -E "^[[:space:]]*${key}[[:space:]]" "$file" 2>/dev/null \
        | grep -v '^[[:space:]]*//' \
        | sed -E "s|^[[:space:]]*${key}[[:space:]]+\"?([^\";]*)\"?[[:space:]]*;.*|\1|" \
        | tail -n1
}

_uu_check_directive() {
    # $1 label, $2 actual, $3 expected (regex), $4 hint
    local label="$1" actual="$2" want="$3" hint="$4"
    if [ -z "$actual" ]; then
        printf '   %s%-44s%s %sunset%s   %s%s%s\n' "$DIM" "$label" "$NOC" "$YELLOW" "$NOC" "$DIM" "$hint" "$NOC"
    elif [[ "$actual" =~ $want ]]; then
        printf '   %s%-44s%s %sOK%s     %s\n' "$BOLD" "$label" "$NOC" "$GREEN" "$NOC" "$actual"
    else
        printf '   %s%-44s%s %sweak%s   %s   %s%s%s\n' "$BOLD" "$label" "$NOC" "$YELLOW" "$NOC" "$actual" "$DIM" "$hint" "$NOC"
    fi
}

run() {
    echo -e "${BOLD}── unattended-upgrades audit ──${NOC}"
    echo

    if ! _uu_present; then
        echo -e "  ${RED}${BOLD}[x] not installed${NOC}"
        echo
        echo -e "  This package applies Debian-Security updates without manual"
        echo -e "  intervention. Strongly recommended on any internet-facing host."
        echo
        echo -e "  ${BOLD}Install + interactive enable:${NOC}"
        echo -e "    ${YELLOW}sudo apt install unattended-upgrades apt-listchanges${NOC}"
        echo -e "    ${YELLOW}sudo dpkg-reconfigure -plow unattended-upgrades${NOC}"
        echo
        printf '  Install now (apt install unattended-upgrades apt-listchanges)? [y/N]: '
        local reply; read -r reply
        if [ "${reply,,}" = "y" ]; then
            if [ "$(id -u)" -ne 0 ]; then
                echo -e "  ${YELLOW}re-running through sudo...${NOC}"
                sudo apt install -y unattended-upgrades apt-listchanges \
                    && sudo dpkg-reconfigure -plow unattended-upgrades
            else
                apt install -y unattended-upgrades apt-listchanges \
                    && dpkg-reconfigure -plow unattended-upgrades
            fi
        fi
        return
    fi

    echo -e "  ${GREEN}[OK] installed${NOC}    $(dpkg-query -W -f='${Version}' unattended-upgrades 2>/dev/null)"
    echo

    # 20auto-upgrades - the on/off switch
    local auto20="/etc/apt/apt.conf.d/20auto-upgrades"
    echo -e "${BOLD}── /etc/apt/apt.conf.d/20auto-upgrades (timer toggle) ──${NOC}"
    if [ -r "$auto20" ]; then
        local update_lists pkg_lists
        update_lists=$(_uu_directive "APT::Periodic::Update-Package-Lists" "$auto20")
        pkg_lists=$(_uu_directive "APT::Periodic::Unattended-Upgrade" "$auto20")
        _uu_check_directive "APT::Periodic::Update-Package-Lists"  "$update_lists" '^"?1"?$' 'should be "1"'
        _uu_check_directive "APT::Periodic::Unattended-Upgrade"    "$pkg_lists"    '^"?1"?$' 'should be "1"'
    else
        echo -e "  ${RED}missing $auto20${NOC} - run: ${YELLOW}sudo dpkg-reconfigure -plow unattended-upgrades${NOC}"
    fi
    echo

    # 50unattended-upgrades - the policy
    local conf="/etc/apt/apt.conf.d/50unattended-upgrades"
    echo -e "${BOLD}── /etc/apt/apt.conf.d/50unattended-upgrades (policy) ──${NOC}"
    if [ -r "$conf" ]; then
        local mail mailrep reboot rtime rmunused syslog
        mail=$(_uu_directive     "Unattended-Upgrade::Mail"                       "$conf")
        mailrep=$(_uu_directive  "Unattended-Upgrade::MailReport"                 "$conf")
        reboot=$(_uu_directive   "Unattended-Upgrade::Automatic-Reboot"           "$conf")
        rtime=$(_uu_directive    "Unattended-Upgrade::Automatic-Reboot-Time"      "$conf")
        rmunused=$(_uu_directive "Unattended-Upgrade::Remove-Unused-Dependencies" "$conf")
        syslog=$(_uu_directive   "Unattended-Upgrade::SyslogEnable"               "$conf")

        _uu_check_directive "Mail"                          "$mail"     '@'         'set to a real inbox to get reports'
        _uu_check_directive "MailReport"                    "$mailrep"  '^on-change|always$'  'on-change is the sweet spot'
        _uu_check_directive "Automatic-Reboot"              "$reboot"   '^true$'    'true if kernel upgrades should reboot'
        _uu_check_directive "Automatic-Reboot-Time"         "$rtime"    '^[0-9]{2}:[0-9]{2}$' 'pick an off-hours window like 03:00'
        _uu_check_directive "Remove-Unused-Dependencies"    "$rmunused" '^true$'    'cleans up stale deps automatically'
        _uu_check_directive "SyslogEnable"                  "$syslog"   '^true$'    'audit trail via journalctl -u unattended-upgrades'

        echo
        echo -e "  ${BOLD}Origins-Pattern (active rules):${NOC}"
        awk '
            /^Unattended-Upgrade::Origins-Pattern[[:space:]]*\{/ {flag=1; next}
            flag && /^[[:space:]]*\};/ {flag=0; next}
            flag && /^[[:space:]]*"[^"]+"[[:space:]]*;/ {
                gsub(/^[[:space:]]+|;[[:space:]]*$/,"")
                print "    " $0
            }
        ' "$conf"
    else
        echo -e "  ${RED}missing $conf${NOC}"
    fi
    echo

    # Timers
    echo -e "${BOLD}── systemd timers ──${NOC}"
    local t
    for t in apt-daily.timer apt-daily-upgrade.timer; do
        if systemctl is-enabled --quiet "$t" 2>/dev/null; then
            local next
            next=$(systemctl show -p NextElapseUSecRealtime --value "$t" 2>/dev/null)
            printf '   %s%-26s%s %senabled%s  %snext: %s%s\n' "$BOLD" "$t" "$NOC" "$GREEN" "$NOC" "$DIM" "$next" "$NOC"
        else
            printf '   %s%-26s%s %sdisabled%s\n' "$BOLD" "$t" "$NOC" "$RED" "$NOC"
        fi
    done
    echo

    echo -e "${BOLD}── verify next run ──${NOC}"
    echo -e "  ${YELLOW}sudo unattended-upgrade --dry-run --debug${NOC}    # what would be upgraded right now"
    echo -e "  ${YELLOW}journalctl -u unattended-upgrades --since today${NOC}  # last run trail"
    echo
}
