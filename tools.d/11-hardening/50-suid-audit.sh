#!/usr/bin/env bash
# title:    SUID/SGID audit
# desc:     List SUID/SGID binaries, flag those NOT shipped by a dpkg package
# requires:
# install:
# tags:     security,suid,audit,privesc
# doc: |
#   Walks /usr /bin /sbin /opt /srv looking for files with the SUID or SGID
#   bit set. Cross-checks each path against `dpkg -S` - anything not
#   tracked by a Debian package is flagged in red (likely candidates for
#   review: hand-rolled installers, leftovers from build-from-source,
#   suspicious binaries).
#
#   Read-only. Skips /proc /sys /dev /run /tmp /var/lib/docker* by default.
# examples:
#   bash tools.d/11-hardening/50-suid-audit.sh

run() {
    echo -e "${BOLD}── SUID / SGID audit ──${NOC}"
    echo

    local roots=(/usr /bin /sbin /opt /srv /usr/local)
    local existing=()
    local r
    for r in "${roots[@]}"; do
        [ -d "$r" ] && existing+=("$r")
    done

    local total=0 unpkg=0 line mode path pkg color tag
    while IFS= read -r line; do
        total=$((total + 1))
        path="$line"
        if pkg=$(dpkg -S "$path" 2>/dev/null); then
            color="$DIM"
            tag="${pkg%%:*}"
        else
            unpkg=$((unpkg + 1))
            color="$RED$BOLD"
            tag="(not in any dpkg package)"
        fi
        mode=$(stat -c '%A' "$path" 2>/dev/null)
        printf '  %s%-12s%s %-50s %s%s%s\n' \
            "$color" "$mode" "$NOC" "$path" "$DIM" "$tag" "$NOC"
    done < <(find "${existing[@]}" \
                -xdev \
                -type f \
                \( -perm -4000 -o -perm -2000 \) \
                2>/dev/null | sort -u)   # -u: /usr/local is also under /usr

    echo
    printf '  total : %d   unpackaged : %s%d%s\n' \
        "$total" \
        "$( [ "$unpkg" -gt 0 ] && echo "$RED$BOLD" || echo "$GREEN" )" \
        "$unpkg" "$NOC"
    if [ "$unpkg" -gt 0 ]; then
        echo -e "  ${DIM}Review unpackaged SUID/SGID binaries - they are common LPE vectors.${NOC}"
    fi
}
