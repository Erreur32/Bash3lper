#!/usr/bin/env bash
# title:    Quick stats (live)
# desc:     Live dashboard - load/CPU/temps/RAM/disks/uptime, auto-refresh
# requires: awk df free uname
# install:  (built-in) - optional: lm-sensors, sysstat, hddtemp
# tags:     system,info,stats,live,dashboard,load,uptime,temperature
# doc: |
#   Live auto-refreshing dashboard:
#     • Uptime + boot time
#     • Load 1/5/15  - colored bar (load1 / nproc)
#     • CPU usage    - bar (Δ /proc/stat between ticks, no iostat needed)
#     • CPU temp     - lm-sensors (CPU Temp/Core 0/Tdie/Tctl/Package id/temp1)
#     • Motherboard  - lm-sensors (Sys Temp/Board Temp)
#     • GPU temp     - lm-sensors (edge/junction/GPU/Tgpu)
#     • HDD temps    - hddtemp -n /dev/<sd|hd|nvme>* (per disk)
#     • Fan speed    - lm-sensors
#     • Memory       - bar (used / total) + swap when present
#     • Disk free    - / and $HOME
#     • System info  - kernel, pkg manager, last update (apt/dnf/pacman/…)
#   Press any key to exit. Refresh interval: BASH3LPER_STATS_INTERVAL (default 2s).
# examples:
#   BASH3LPER_STATS_INTERVAL=1 …    # 1-second refresh
#   uptime ; cat /proc/loadavg      # raw load
#   sensors                         # raw lm-sensors output
#   hddtemp -n /dev/sda             # one disk's temperature
#   free -h                         # memory
#   df -h /                         # disk free

run() {
    # ── Colors ──────────────────────────────────────────────────────────
    local C_RST C_DIM C_HDR C_KEY C_VAL C_HR C_OK C_WARN C_BAD
    if [ -t 1 ] && [ "${NO_COLOR-}" != "1" ]; then
        C_RST=$'\e[0m'; C_DIM=$'\e[2m'
        C_HDR=$'\e[1;38;5;208m'
        C_KEY=$'\e[38;5;39m'
        C_VAL=$'\e[38;5;255m'
        C_HR=$'\e[38;5;240m'
        C_OK=$'\e[38;5;46m'
        C_WARN=$'\e[38;5;226m'
        C_BAD=$'\e[38;5;196m'
    else
        C_RST=""; C_DIM=""; C_HDR=""; C_KEY=""; C_VAL=""; C_HR=""
        C_OK=""; C_WARN=""; C_BAD=""
    fi
    local LINE; LINE="$(printf '%64s' '' | tr ' ' '─')"

    _row() { printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\n" "$1" "$2"; }
    _hdr() { printf "\n${C_HDR}%s${C_RST}\n${C_HR}%s${C_RST}\n" "$1" "$LINE"; }

    _temp_color() {
        local t=${1:-0}
        if   [ "$t" -ge 80 ]; then printf '%s' "$C_BAD"
        elif [ "$t" -ge 65 ]; then printf '%s' "$C_WARN"
        else                       printf '%s' "$C_OK"
        fi
    }

    # bar(): used total width  → colored gauge + percent
    _bar() {
        local used=$1 total=$2 width=${3:-30}
        awk -v u="$used" -v t="$total" -v w="$width" \
            -v g="$C_OK" -v y="$C_WARN" -v r="$C_BAD" -v d="$C_DIM" -v z="$C_RST" 'BEGIN{
            if (t<=0) t=1
            pct = u*100/t
            if (pct>100) pct=100
            fill = int(u*w/t); if (fill>w) fill=w
            col = g; if (pct>=60) col=y; if (pct>=85) col=r
            bar=""; for(i=0;i<fill;i++)  bar=bar"█"
            emp=""; for(i=0;i<w-fill;i++) emp=emp"░"
            printf "%s%s%s%s%s %s%5.1f%%%s", col, bar, d, emp, z, col, pct, z
        }'
    }

    # ── Static info (computed once) ─────────────────────────────────────
    local kernel hostname ncpu mem_total_kib pm last_update os cpu_model lan_iface lan_ip
    kernel=$(uname -r)
    hostname=$(uname -n)
    ncpu=$(nproc 2>/dev/null || echo 1)
    mem_total_kib=$(awk '/^MemTotal:/ {print $2}' /proc/meminfo)

    # OS pretty name (kernel + distro pretty name).
    os="$(uname -s)"
    if [ -r /etc/os-release ]; then
        # shellcheck disable=SC1091
        local PRETTY_NAME=""; . /etc/os-release
        [ -n "${PRETTY_NAME:-}" ] && os="$os ${PRETTY_NAME}"
    fi

    # CPU model: prefer lscpu (handles "Model name"), fallback to /proc/cpuinfo.
    cpu_model=""
    if command -v lscpu >/dev/null 2>&1; then
        cpu_model=$(lscpu 2>/dev/null | awk -F': +' '/^Model name/{print $2; exit}')
    fi
    [ -z "$cpu_model" ] && cpu_model=$(awk -F': ' '/^model name/{print $2; exit}' /proc/cpuinfo)
    [ -z "$cpu_model" ] && cpu_model="unknown"

    # Default LAN interface + IPv4 (route-based; falls back to first non-loopback).
    lan_iface=""; lan_ip=""
    if command -v ip >/dev/null 2>&1; then
        lan_iface=$(ip -4 route show default 2>/dev/null | awk '{print $5; exit}')
        if [ -n "$lan_iface" ]; then
            lan_ip=$(ip -4 -o addr show dev "$lan_iface" 2>/dev/null \
                      | awk '{print $4; exit}' | cut -d/ -f1)
        fi
        if [ -z "$lan_ip" ]; then
            read -r lan_iface lan_ip < <(ip -4 -o addr show scope global 2>/dev/null \
                | awk '{print $2, $4; exit}')
            lan_ip="${lan_ip%%/*}"
        fi
    fi
    [ -z "$lan_ip" ]    && lan_ip="n/a"
    [ -z "$lan_iface" ] && lan_iface="?"

    pm=""
    if   [ -d /var/lib/pacman/local ];                                       then pm="pacman"
    elif [ -r /var/log/apt/history.log ] || [ -r /var/log/dpkg.log ];        then pm="apt"
    elif command -v dnf    >/dev/null 2>&1 && [ -r /var/log/dnf.rpm.log ];   then pm="dnf"
    elif command -v yum    >/dev/null 2>&1 && [ -r /var/log/yum.log ];       then pm="yum"
    elif command -v zypper >/dev/null 2>&1 && [ -r /var/log/zypp/history ];  then pm="zypper"
    elif command -v apk    >/dev/null 2>&1 && [ -r /var/log/apk.log ];       then pm="apk"
    fi
    last_update=""
    case "$pm" in
        pacman) last_update=$(stat -c %y /var/lib/pacman/local 2>/dev/null | awk '{print $1}') ;;
        apt)
            if command -v zgrep >/dev/null 2>&1; then
                last_update=$(zgrep -h '^Start-Date:' \
                                /var/log/apt/history.log \
                                /var/log/apt/history.log.*.gz 2>/dev/null \
                              | sort | tail -1 | awk '{print $2}')
            fi
            [ -z "$last_update" ] && [ -s /var/log/apt/history.log ] && \
                last_update=$(grep -h '^Start-Date:' /var/log/apt/history.log 2>/dev/null \
                              | tail -1 | awk '{print $2}')
            [ -z "$last_update" ] && [ -r /var/log/dpkg.log ] && \
                last_update=$(awk 'END{print $1}' /var/log/dpkg.log 2>/dev/null)
            ;;
        dnf)    last_update=$(stat -c %y /var/log/dnf.rpm.log    2>/dev/null | awk '{print $1}') ;;
        yum)    last_update=$(stat -c %y /var/log/yum.log        2>/dev/null | awk '{print $1}') ;;
        zypper) last_update=$(tail -1     /var/log/zypp/history  2>/dev/null | awk -F'|' '{print $1}') ;;
        apk)    last_update=$(stat -c %y /var/log/apk.log        2>/dev/null | awk '{print $1}') ;;
    esac
    [ -z "$last_update" ] && last_update="n/a"
    [ -z "$pm" ]          && pm="unknown"

    # ── Dynamic samplers ────────────────────────────────────────────────
    # Keep prev /proc/stat snapshot across ticks to compute true CPU%.
    local prev_idle=0 prev_total=0
    local cpu_sample="0 0 0"

    # Sets cpu_sample="user_pct sys_pct total_pct". Called directly (never in
    # a subshell) so the prev_* counters really advance between ticks.
    _sample_cpu() {
        local _ u n s i w x y rest
        read -r _ u n s i w x y rest < /proc/stat
        local idle=$(( i + w ))
        local total=$(( u + n + s + i + w + x + y ))
        local du=$(( u - prev_u )) dn=$(( n - prev_n ))
        local ds=$(( s - prev_s ))
        local di=$(( idle - prev_idle ))
        local dt=$(( total - prev_total ))
        prev_u=$u; prev_n=$n; prev_s=$s
        prev_idle=$idle; prev_total=$total
        if [ "$dt" -le 0 ]; then cpu_sample="0 0 0"; return; fi
        cpu_sample=$(awk -v du="$du" -v dn="$dn" -v ds="$ds" -v di="$di" -v dt="$dt" 'BEGIN{
            printf "%.1f %.1f %.1f", (du+dn)*100/dt, ds*100/dt, (dt-di)*100/dt
        }')
    }

    # Echoes "cpu_temp mb_temp gpu_temp fan"  (each "-" when unavailable).
    # CPU/MB regex mirror Monitor32 -a (CPU Temp / Core 0 / Sys Temp / Board Temp).
    _sample_temps() {
        local cpu="-" mb="-" gpu="-" fan="-" out=""
        if command -v sensors >/dev/null 2>&1; then
            out=$(sensors 2>/dev/null)
            cpu=$(printf '%s\n' "$out" | awk '
                /^(CPU Temp|Core 0|Tdie|Tctl|Package id|temp1)/ {
                    for (i=1;i<=NF;i++) if ($i ~ /^\+?[0-9]+(\.[0-9]+)?°?C?$/) {
                        gsub(/[+°C]/,"",$i); sub(/\..*/,"",$i); print $i; exit
                    }
                }')
            mb=$(printf '%s\n' "$out" | awk '
                /^(Sys Temp|Board Temp|MB Temp|systin)/ {
                    for (i=1;i<=NF;i++) if ($i ~ /^\+?[0-9]+(\.[0-9]+)?°?C?$/) {
                        gsub(/[+°C]/,"",$i); sub(/\..*/,"",$i); print $i; exit
                    }
                }')
            gpu=$(printf '%s\n' "$out" | awk '
                /^(edge|junction|GPU|Tgpu)/ {
                    for (i=1;i<=NF;i++) if ($i ~ /^\+?[0-9]+(\.[0-9]+)?°?C?$/) {
                        gsub(/[+°C]/,"",$i); sub(/\..*/,"",$i); print $i; exit
                    }
                }')
            fan=$(printf '%s\n' "$out" | awk '/^fan/ {print $2; exit}')
        fi
        if [ -z "$cpu" ] || [ "$cpu" = "-" ]; then
            local zone raw
            for zone in /sys/class/thermal/thermal_zone*/temp; do
                [ -r "$zone" ] || continue
                raw=$(cat "$zone" 2>/dev/null) || continue
                [ -n "$raw" ] && cpu=$(( raw / 1000 )) && break
            done
        fi
        echo "${cpu:--} ${mb:--} ${gpu:--} ${fan:--}"
    }

    # Echo "/dev/X:TT /dev/Y:TT …" using hddtemp (Monitor32 style).
    # Skips silently when hddtemp is not installed or no readable disks.
    _sample_hddtemps() {
        command -v hddtemp >/dev/null 2>&1 || { echo ""; return; }
        local d out="" t
        for d in /sys/block/sd* /sys/block/hd* /sys/block/nvme*n*; do
            [ -e "$d" ] || continue
            local name; name=$(basename "$d")
            t=$(hddtemp -n "/dev/$name" 2>/dev/null)
            [ -z "$t" ] && continue
            # hddtemp returns a bare integer when -n; numeric or "drv supported"
            case "$t" in
                ''|*[!0-9]*) continue ;;
            esac
            out+="${name}:${t} "
        done
        printf '%s' "${out% }"
    }

    # ── Render ──────────────────────────────────────────────────────────
    local interval="${BASH3LPER_STATS_INTERVAL:-2}"
    local prev_u=0 prev_n=0 prev_s=0
    # Prime the CPU counters so the first tick already shows real usage.
    _sample_cpu
    sleep 0.1

    # Hide cursor; restore + show on exit (Ctrl-C, return).
    local _cursor_was_visible=1
    # Ctrl+C must leave the loop (exit 130); the EXIT trap shows the cursor.
    [ -t 1 ] && { printf '\e[?25l'; trap 'printf "\e[?25h\n"; trap - EXIT' EXIT; trap 'exit 130' INT TERM; }

    local first=1
    while :; do
        # Move home + clear-to-end on subsequent frames; full clear on first.
        if [ "$first" = 1 ]; then printf '\e[2J\e[H'; first=0
        else                       printf '\e[H'
        fi

        # - Header -
        printf "${C_HDR}📊  Bash3lper - live stats${C_RST}  ${C_DIM}(%s @ %s)${C_RST}\e[K\n" \
            "$hostname" "$(date '+%H:%M:%S')"
        printf "${C_HR}%s${C_RST}\e[K\n" "$LINE"

        # - Uptime / Load -
        local upretty boot la1 la5 la15 procs
        upretty=$(uptime -p 2>/dev/null | sed 's/^up //')
        boot=$(   uptime -s 2>/dev/null)
        read -r la1 la5 la15 procs _ < /proc/loadavg

        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\e[K\n" "Uptime" "${upretty:-n/a}"
        printf "  ${C_KEY}%-14s${C_RST} ${C_DIM}%s${C_RST}\e[K\n" "Boot at" "${boot:-n/a}"

        # Load bar: scale load1 against ncpu (1.0 == fully loaded).
        local la1_x100 ncpu_x100
        la1_x100=$(awk -v x="$la1" 'BEGIN{printf "%d", x*100}')
        ncpu_x100=$(( ncpu * 100 ))
        printf "  ${C_KEY}%-14s${C_RST} %s  ${C_DIM}1m=%s 5m=%s 15m=%s · %s CPU · %s${C_RST}\e[K\n" \
            "Load" "$(_bar "$la1_x100" "$ncpu_x100" 24)" \
            "$la1" "$la5" "$la15" "$ncpu" "$procs"

        # - CPU usage -
        local cpu_u cpu_s cpu_t
        _sample_cpu
        read -r cpu_u cpu_s cpu_t <<<"$cpu_sample"
        local cpu_t_int; cpu_t_int=$(awk -v x="$cpu_t" 'BEGIN{printf "%d", x}')
        printf "  ${C_KEY}%-14s${C_RST} %s  ${C_DIM}user=%s%% sys=%s%%${C_RST}\e[K\n" \
            "CPU" "$(_bar "$cpu_t_int" 100 24)" "$cpu_u" "$cpu_s"

        # - Temps / fan -
        local t_cpu t_mb t_gpu fan_rpm
        read -r t_cpu t_mb t_gpu fan_rpm < <(_sample_temps)
        _print_temp() {  # label value
            if [ -n "$2" ] && [ "$2" != "-" ]; then
                local tc; tc=$(_temp_color "$2")
                printf "  ${C_KEY}%-14s${C_RST} ${tc}%s°C${C_RST}\e[K\n" "$1" "$2"
            else
                printf "  ${C_KEY}%-14s${C_RST} ${C_DIM}n/a${C_RST}\e[K\n" "$1"
            fi
        }
        _print_temp "CPU temp"     "$t_cpu"
        _print_temp "Motherboard"  "$t_mb"
        _print_temp "GPU temp"     "$t_gpu"
        if [ "$fan_rpm" != "-" ] && [ -n "$fan_rpm" ]; then
            printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s RPM${C_RST}\e[K\n" "Fan" "$fan_rpm"
        else
            printf "  ${C_KEY}%-14s${C_RST} ${C_DIM}n/a${C_RST}\e[K\n" "Fan"
        fi

        # - Memory -
        local mem_avail mem_used swapt swapf swapu
        mem_avail=$(awk '/^MemAvailable:/{print $2}' /proc/meminfo)
        swapt=$(    awk '/^SwapTotal:/   {print $2}' /proc/meminfo)
        swapf=$(    awk '/^SwapFree:/    {print $2}' /proc/meminfo)
        mem_used=$(( mem_total_kib - mem_avail ))
        swapu=$(( swapt - swapf ))
        local mem_used_h mem_total_h
        mem_used_h=$( awk -v k="$mem_used"      'BEGIN{printf "%.1f", k/1024/1024}')
        mem_total_h=$(awk -v k="$mem_total_kib" 'BEGIN{printf "%.1f", k/1024/1024}')
        printf "  ${C_KEY}%-14s${C_RST} %s  ${C_DIM}%s / %s GiB${C_RST}\e[K\n" \
            "Memory" "$(_bar "$mem_used" "$mem_total_kib" 24)" "$mem_used_h" "$mem_total_h"
        if [ "${swapt:-0}" -gt 0 ]; then
            local swapu_h swapt_h
            swapu_h=$(awk -v k="$swapu" 'BEGIN{printf "%.1f", k/1024/1024}')
            swapt_h=$(awk -v k="$swapt" 'BEGIN{printf "%.1f", k/1024/1024}')
            printf "  ${C_KEY}%-14s${C_RST} %s  ${C_DIM}%s / %s GiB${C_RST}\e[K\n" \
                "Swap" "$(_bar "$swapu" "$swapt" 24)" "$swapu_h" "$swapt_h"
        else
            printf "  ${C_KEY}%-14s${C_RST} ${C_DIM}no swap${C_RST}\e[K\n" "Swap"
        fi

        # - Disks (sampled each tick - cheap) -
        local disk_root disk_home
        disk_root=$(df -h /     2>/dev/null | awk 'NR==2 {print $4" free / "$2}')
        disk_home=$(df -h "$HOME" 2>/dev/null | awk 'NR==2 {print $4" free / "$2}')
        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\e[K\n" "Disk /"      "${disk_root:-n/a}"
        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\e[K\n" "Disk \$HOME" "${disk_home:-n/a}"

        # - HDD temps (hddtemp; silent if not installed) -
        local hdds; hdds=$(_sample_hddtemps)
        if [ -n "$hdds" ]; then
            local pair name temp tc line=""
            for pair in $hdds; do
                name="${pair%%:*}"; temp="${pair##*:}"
                tc=$(_temp_color "$temp")
                line+="${C_DIM}${name}${C_RST}=${tc}${temp}°C${C_RST}  "
            done
            printf "  ${C_KEY}%-14s${C_RST} %s\e[K\n" "HDD temps" "$line"
        elif command -v hddtemp >/dev/null 2>&1; then
            printf "  ${C_KEY}%-14s${C_RST} ${C_DIM}no readable disks (try sudo)${C_RST}\e[K\n" "HDD temps"
        fi

        # - Static system -
        printf "  ${C_HR}%s${C_RST}\e[K\n" "$LINE"
        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}  ${C_DIM}(%s · last update %s)${C_RST}\e[K\n" \
            "Kernel" "$kernel" "$pm" "$last_update"

        printf "${C_HDR}System${C_RST}\e[K\n"
        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\e[K\n" "Hostname" "$hostname"
        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\e[K\n" "OS"       "$os"

        printf "${C_HDR}CPU${C_RST}\e[K\n"
        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\e[K\n" "Number" "$ncpu"
        printf "  ${C_KEY}%-14s${C_RST} ${C_VAL}%s${C_RST}\e[K\n" "Model"  "$cpu_model"

        printf "${C_HDR}Network${C_RST}\e[K\n"
        printf "  ${C_KEY}%-22s${C_RST} ${C_VAL}%s${C_RST}\e[K\n" \
            "IP LAN ($lan_iface)" "$lan_ip"

        # - Footer -
        printf "\n${C_DIM}>>  press any key to exit · refresh every %ss · BASH3LPER_STATS_INTERVAL to tune${C_RST}\e[K\n" "$interval"
        # Erase any trailing rows from previous frames.
        printf '\e[J'

        # Wait for key (interruptible refresh).
        if read -rsn 1 -t "$interval" _; then break; fi
    done

    # Cleanup: restore cursor, drop trap.
    [ -t 1 ] && { printf '\e[?25h'; trap - INT TERM EXIT; }
    echo
}
