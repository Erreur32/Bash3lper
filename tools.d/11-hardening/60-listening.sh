#!/usr/bin/env bash
# title:    listening services
# desc:     Map TCP/UDP listeners to PID/binary - surface attack-surface
# requires: ss
# install:  apt install iproute2
# tags:     security,network,audit,exposure
# doc: |
#   Lists every TCP/UDP socket in LISTEN state with its owning PID and the
#   path of the executable. Useful to spot:
#     - daemons bound to 0.0.0.0 that should be on 127.0.0.1
#     - unexpected listeners (forgotten test servers, malware C2)
#     - cups-browsed on UDP/631 (CVE-2024-47076 class)
#
#   Anything bound to 0.0.0.0 / :: is highlighted as "public".
#   Read-only. Needs root (or CAP_NET_ADMIN) to see PIDs of foreign procs.
# examples:
#   sudo bash tools.d/11-hardening/60-listening.sh
#   ss -ltnp
#   ss -lunp

run() {
    if [ "$(id -u)" -ne 0 ]; then
        echo -e "  ${YELLOW}note: running as non-root - PID/binary columns may be empty${NOC}"
        echo
    fi
    echo -e "${BOLD}── TCP listeners ──${NOC}"
    _ss_table tcp
    echo
    echo -e "${BOLD}── UDP listeners ──${NOC}"
    _ss_table udp
}

_ss_table() {
    local proto="$1" flag
    case "$proto" in
        tcp) flag="-ltnp" ;;
        udp) flag="-lunp" ;;
    esac
    # Header row + parse: Local Address:Port and the users:(("name",pid=...,fd=...)) col
    printf '  %-22s %-22s %s\n' "Local" "Process" "Exposure"
    ss $flag 2>/dev/null | awk 'NR>1 {print}' | while IFS= read -r line; do
        # ss columns vary by version; parse the last two lazily.
        local local_addr proc tag color exe pid binname
        local_addr=$(awk '{print $4}' <<<"$line")
        proc=$(grep -oE 'users:\(\([^)]*\)\)' <<<"$line" | head -n1)
        binname=$(grep -oE '"[^"]+"' <<<"$proc" | head -n1 | tr -d '"')
        pid=$(grep -oE 'pid=[0-9]+' <<<"$proc" | head -n1 | cut -d= -f2)
        if [ -n "$pid" ] && [ -r "/proc/$pid/exe" ]; then
            exe=$(readlink "/proc/$pid/exe" 2>/dev/null)
        else
            exe=""
        fi

        case "$local_addr" in
            0.0.0.0:*|'[::]':*|'*:'*) color="$RED$BOLD"; tag="public" ;;
            127.*:*|'[::1]':*)        color="$GREEN";    tag="loopback" ;;   # all of 127/8 (eg 127.0.0.53%lo)
            *)                        color="$YELLOW";   tag="bound" ;;
        esac
        printf '  %-22s %s%-22s%s %s%s%s  %s\n' \
            "$local_addr" \
            "$BOLD" "${binname:-?} (${pid:-?})" "$NOC" \
            "$color" "$tag" "$NOC" \
            "${exe:-}"
    done
}
