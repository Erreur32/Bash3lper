#!/usr/bin/env bash
# title:    All user crontabs
# desc:     Crontab of every login user (UID >= 1000)
# requires: crontab
# install:  apt install cron
# tags:     cron,scheduling,audit
# doc: |
#   Iterates through /etc/passwd and dumps each non-empty crontab. Skips
#   system accounts and nologin/false shells.
# examples:
#   crontab -l                    # current user
#   crontab -u USER -l
#   ls /etc/cron.d/               # drop-in jobs
#   ls /etc/cron.{hourly,daily,weekly,monthly}/
#   systemctl list-timers         # systemd alternative

run() {
    while IFS=: read -r user _ uid _ _ _ shell; do
        if [ "$uid" -ge 1000 ] \
            && [ "$shell" != "/usr/sbin/nologin" ] \
            && [ "$shell" != "/bin/false" ]; then
            local out
            out=$(crontab -u "$user" -l 2>/dev/null) || continue
            [ -n "$out" ] && printf '\n==> %s:\n%s\n' "$user" "$out"
        fi
    done < /etc/passwd
    echo
    echo "── /etc/cron.d ──"
    ls -1 /etc/cron.d 2>/dev/null
}
