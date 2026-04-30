#!/usr/bin/env bash
# title:    kernel status
# desc:     Show running kernel, taint flags, mitigations summary
# requires:
# install:
# tags:     security,kernel,info,mitigations
# doc: |
#   Quick read-only snapshot useful before/after applying CVE mitigations:
#     - running kernel (uname -r) and date of build
#     - /proc/sys/kernel/tainted (0 = clean)
#     - /sys/devices/system/cpu/vulnerabilities/* (Spectre/Meltdown/etc.)
#     - loaded modules count and any flagged "out-of-tree" (taint O)
# examples:
#   uname -a
#   cat /sys/devices/system/cpu/vulnerabilities/*

run() {
    echo -e "${BOLD}── kernel ──${NOC}"
    uname -a
    if [ -r /proc/version ]; then
        printf '  build: %s\n' "$(cat /proc/version)"
    fi
    echo
    echo -e "${BOLD}── taint ──${NOC}"
    if [ -r /proc/sys/kernel/tainted ]; then
        local t; t=$(cat /proc/sys/kernel/tainted)
        if [ "$t" = "0" ]; then
            echo -e "  ${GREEN}clean (0)${NOC}"
        else
            echo -e "  ${YELLOW}tainted: ${t}${NOC}  (see Documentation/admin-guide/tainted-kernels.rst)"
        fi
    fi
    echo
    echo -e "${BOLD}── CPU vulnerabilities ──${NOC}"
    if [ -d /sys/devices/system/cpu/vulnerabilities ]; then
        local f base val color
        for f in /sys/devices/system/cpu/vulnerabilities/*; do
            base=$(basename "$f")
            val=$(cat "$f" 2>/dev/null)
            case "$val" in
                'Not affected'*)        color="$GREEN" ;;
                Mitigation:*)           color="$GREEN" ;;
                Vulnerable*)            color="$RED" ;;
                *)                      color="$YELLOW" ;;
            esac
            printf '  %-22s %b%s%b\n' "$base" "$color" "$val" "$NOC"
        done
    else
        echo "  (sysfs entry missing)"
    fi
    echo
    echo -e "${BOLD}── modules ──${NOC}"
    local total
    total=$(lsmod 2>/dev/null | tail -n +2 | wc -l)
    printf '  loaded modules : %s\n' "$total"
}
