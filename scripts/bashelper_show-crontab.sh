#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bashelper_header
source "${SCRIPT_DIR}/bashelper_header"

show_crontab (){
clear
write_header
write_header " List Crontab all Users:"

 "${SCRIPT_DIR}/bashelper_Cronall.sh"
 # Limit to real login users (UID >= 1000) to avoid spam from system accounts.
 while IFS=: read -r user _ uid _ _ _ shell; do
   if [ "$uid" -ge 1000 ] && [ "$shell" != "/usr/sbin/nologin" ] && [ "$shell" != "/bin/false" ]; then
     out=$(crontab -u "$user" -l 2>/dev/null) || continue
     [ -n "$out" ] && printf '\n==> %s:\n%s\n' "$user" "$out"
   fi
 done < /etc/passwd
 echo -e "\n ${NOC}"
 pause
}


show_crontab
