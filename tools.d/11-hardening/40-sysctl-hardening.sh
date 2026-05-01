#!/usr/bin/env bash
# title:    sysctl hardening
# desc:     Audit/apply kernel runtime hardening (kptr, dmesg, kexec, fs.protected, userns)
# requires:
# install:
# tags:     security,sysctl,kernel,hardening,lpe
# doc: |
#   Audits a curated set of sysctl knobs that mitigate broad classes of
#   local privilege-escalation kernel bugs (e.g. CVE-2024-1086 nf_tables
#   needed unprivileged user namespaces - disabling them blunts that
#   class entirely). Read-only by default.
#
#   Knobs audited:
#     kernel.kptr_restrict              hide kernel pointers from /proc
#     kernel.dmesg_restrict             non-root cannot read dmesg
#     kernel.kexec_load_disabled        block runtime kexec (post-boot)
#     kernel.unprivileged_bpf_disabled  unprivileged eBPF off
#     kernel.unprivileged_userns_clone  unpriv user namespaces (Debian)
#     fs.protected_symlinks             classic /tmp symlink races
#     fs.protected_hardlinks            hardlink-based privesc
#     fs.protected_fifos                /tmp FIFO race
#     fs.protected_regular              /tmp regular-file race
#
#   Apply: writes /etc/sysctl.d/99-bash3lper-hardening.conf and runs
#         `sysctl --system`. Reversible by deleting that file.
# examples:
#   bash tools.d/11-hardening/40-sysctl-hardening.sh
#   sudo bash tools.d/11-hardening/40-sysctl-hardening.sh apply

declare -gA HARDENING_TARGETS=(
    [kernel.kptr_restrict]=2
    [kernel.dmesg_restrict]=1
    [kernel.kexec_load_disabled]=1
    [kernel.unprivileged_bpf_disabled]=1
    [kernel.unprivileged_userns_clone]=0
    [fs.protected_symlinks]=1
    [fs.protected_hardlinks]=1
    [fs.protected_fifos]=2
    [fs.protected_regular]=2
)

# Print keys in a fixed display order (associative arrays don't preserve it).
_hardening_keys() {
    cat <<'EOF'
kernel.kptr_restrict
kernel.dmesg_restrict
kernel.kexec_load_disabled
kernel.unprivileged_bpf_disabled
kernel.unprivileged_userns_clone
fs.protected_symlinks
fs.protected_hardlinks
fs.protected_fifos
fs.protected_regular
EOF
}

_sysctl_audit() {
    echo -e "${BOLD}── sysctl hardening audit ──${NOC}"
    echo
    local key target current color note
    while IFS= read -r key; do
        target="${HARDENING_TARGETS[$key]}"
        current=$(sysctl -n "$key" 2>/dev/null || echo "n/a")
        if [ "$current" = "n/a" ]; then
            color="$DIM"; note="(not present on this kernel)"
        elif [ "$current" = "$target" ]; then
            color="$GREEN"; note="ok"
        else
            color="$YELLOW"; note="want $target"
        fi
        printf '  %-38s %scur=%s%s  %s\n' "$key" "$color" "$current" "$NOC" "$note"
    done < <(_hardening_keys)
    echo
    if [ -e /etc/sysctl.d/99-bash3lper-hardening.conf ]; then
        echo -e "  ${GREEN}/etc/sysctl.d/99-bash3lper-hardening.conf present${NOC}"
    else
        echo -e "  ${DIM}/etc/sysctl.d/99-bash3lper-hardening.conf not yet written${NOC}"
    fi
}

_sysctl_apply() {
    if [ "$(id -u)" -ne 0 ]; then
        echo -e "  ${RED}root required${NOC} - re-run with sudo."
        return 1
    fi
    local f=/etc/sysctl.d/99-bash3lper-hardening.conf
    {
        echo "# Written by bash3lper hardening - see tools.d/11-hardening/40-sysctl-hardening.sh"
        local key
        while IFS= read -r key; do
            # Skip knobs the running kernel doesn't expose, otherwise sysctl
            # --system rejects the whole file.
            if [ -e "/proc/sys/${key//.//}" ]; then
                printf '%s = %s\n' "$key" "${HARDENING_TARGETS[$key]}"
            fi
        done < <(_hardening_keys)
    } > "$f"
    chmod 644 "$f"
    echo -e "  wrote ${YELLOW}$f${NOC}"
    sysctl --system >/dev/null && echo -e "  ${GREEN}sysctl --system applied${NOC}"
}

_sysctl_revert() {
    if [ "$(id -u)" -ne 0 ]; then
        echo -e "  ${RED}root required${NOC} - re-run with sudo."
        return 1
    fi
    if [ -e /etc/sysctl.d/99-bash3lper-hardening.conf ]; then
        rm -f /etc/sysctl.d/99-bash3lper-hardening.conf
        sysctl --system >/dev/null
        echo -e "  ${GREEN}removed and reloaded${NOC} - running values revert at next boot"
    else
        echo "  nothing to revert."
    fi
}

run() {
    echo
    echo -e "  ${BOLD}sysctl hardening${NOC}"
    echo
    echo "    1) Audit (read-only, default)"
    echo "    2) Apply  (write /etc/sysctl.d/99-bash3lper-hardening.conf) [root]"
    echo "    3) Revert (remove that file)                                [root]"
    echo "    q) Back"
    echo
    printf '  > '
    local choice; read -r choice
    case "$choice" in
        2) _sysctl_apply ;;
        3) _sysctl_revert ;;
        q|Q|'') ;;
        *) _sysctl_audit ;;
    esac
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    case "${1:-audit}" in
        apply)  _sysctl_apply ;;
        revert) _sysctl_revert ;;
        *)      _sysctl_audit ;;
    esac
fi
