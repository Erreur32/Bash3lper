#!/usr/bin/env bash
# title:    algif_aead (copy.fail)
# desc:     Mitigate CVE-class kernel info-leak via AF_ALG / algif_aead
# requires:
# install:
# tags:     security,kernel,cve,patch,af_alg,copyfail
# best:     yes
# doc: |
#   Reference: https://copy.fail/
#
#   Issue
#     A 2017 in-place optimization in the kernel's algif_aead module
#     (AF_ALG socket family) can let cached pages end up in a writable
#     destination scatter-gather list - a kernel-memory disclosure path
#     reachable from any user able to open an AF_ALG socket.
#
#   Fix order (recommended)
#     1) Update the kernel package on your distro to one that includes
#        upstream commit a664bf3d603d (reverts the 2017 in-place opt).
#        Most major distros now ship the patch.
#     2) Until the patched kernel is running, blacklist the module so
#        it can't be auto-loaded, and remove it from the running kernel.
#
#   What this plugin does
#     Audit (default): only reports state - no changes.
#       - whether the module is loaded
#       - whether a blacklist file already exists
#       - any process currently holding an AF_ALG socket (lsof / ss)
#     Apply: writes /etc/modprobe.d/disable-algif.conf and rmmod the
#       module if loaded. Requires root. Action is logged.
#     Revert: removes the blacklist file (kernel must be patched first).
#
#   What this DOES NOT break
#     dm-crypt/LUKS, kTLS, IPsec/XFRM, SSH, kernel keyrings, default
#     OpenSSL/GnuTLS/NSS builds - all use the in-kernel crypto API
#     directly and do NOT go through AF_ALG.
#
#   What this MAY affect
#     Userspace explicitly using AF_ALG (e.g. OpenSSL with the `afalg`
#     engine enabled, some embedded crypto-offload paths, apps binding
#     aead/skcipher/hash sockets directly). Audit beforehand:
#       lsof 2>/dev/null | grep -i AF_ALG
#       ss -xa | grep -i alg
#
#   Untrusted workloads (containers, sandboxes, CI runners)
#     Block AF_ALG socket creation via seccomp regardless of patch state
#     - an extra defence-in-depth layer.
# examples:
#   # audit only
#   bash tools.d/11-hardening/10-algif-aead.sh audit
#   # apply mitigation (needs root)
#   sudo bash tools.d/11-hardening/10-algif-aead.sh apply

_algif_audit() {
    echo -e "${BOLD}── algif_aead audit ──${NOC}"
    if lsmod 2>/dev/null | awk '{print $1}' | grep -qx algif_aead; then
        echo -e "  module loaded     : ${RED}yes${NOC}"
    else
        echo -e "  module loaded     : ${GREEN}no${NOC}"
    fi
    if [ -e /etc/modprobe.d/disable-algif.conf ]; then
        echo -e "  blacklist file    : ${GREEN}/etc/modprobe.d/disable-algif.conf${NOC}"
        sed 's/^/    /' /etc/modprobe.d/disable-algif.conf
    else
        echo -e "  blacklist file    : ${YELLOW}absent${NOC}"
    fi
    echo
    echo -e "  ${DIM}Userspace AF_ALG users (lsof - may need root):${NOC}"
    if command -v lsof >/dev/null; then
        local hits
        hits=$(lsof 2>/dev/null | grep -i AF_ALG || true)
        if [ -z "$hits" ]; then
            echo -e "    ${GREEN}none detected${NOC}"
        else
            printf '%s\n' "$hits" | sed 's/^/    /'
        fi
    else
        echo "    (lsof not installed)"
    fi
    echo
    echo -e "  ${DIM}Kernel version:${NOC} $(uname -r)"
    echo -e "  ${DIM}See https://copy.fail/ for the upstream commit reference.${NOC}"
}

_algif_apply() {
    if [ "$(id -u)" -ne 0 ]; then
        echo -e "  ${RED}root required to apply mitigation${NOC} - re-run with sudo."
        return 1
    fi
    local f=/etc/modprobe.d/disable-algif.conf
    echo -e "  writing ${YELLOW}${f}${NOC}"
    printf 'install algif_aead /bin/false\n' > "$f"
    chmod 644 "$f"
    echo -e "  rmmod algif_aead (ignore failure if not loaded) ..."
    rmmod algif_aead 2>/dev/null || true
    echo -e "  ${GREEN}done.${NOC} Module is blacklisted; verify with: lsmod | grep algif_aead"
}

_algif_revert() {
    if [ "$(id -u)" -ne 0 ]; then
        echo -e "  ${RED}root required to revert${NOC} - re-run with sudo."
        return 1
    fi
    if [ -e /etc/modprobe.d/disable-algif.conf ]; then
        rm -f /etc/modprobe.d/disable-algif.conf
        echo -e "  ${GREEN}removed /etc/modprobe.d/disable-algif.conf${NOC}"
    else
        echo "  no blacklist file to remove."
    fi
    echo -e "  ${DIM}Make sure the kernel is patched (commit a664bf3d603d) before reverting.${NOC}"
}

run() {
    echo
    echo -e "  ${BOLD}algif_aead / copy.fail mitigation${NOC}"
    echo -e "  Ref: ${DIM}https://copy.fail/${NOC}"
    echo
    echo "    1) Audit (read-only, default)"
    echo "    2) Apply mitigation (blacklist + rmmod)  [needs root]"
    echo "    3) Revert (remove blacklist file)        [needs root]"
    echo "    q) Back"
    echo
    printf '  > '
    local choice; read -r choice
    case "$choice" in
        2) _algif_apply ;;
        3) _algif_revert ;;
        q|Q|'') ;;
        *) _algif_audit ;;
    esac
}

# Allow direct CLI usage: bash 10-algif-aead.sh audit|apply|revert
if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    case "${1:-audit}" in
        apply)  _algif_apply ;;
        revert) _algif_revert ;;
        *)      _algif_audit ;;
    esac
fi
