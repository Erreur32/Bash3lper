#!/usr/bin/env bash
# title:    fail2ban status
# desc:     List active jails and banned IPs
# requires: fail2ban-client
# install:  apt install fail2ban
# tags:     security,bans,ssh,intrusion
# doc: |
#   fail2ban scans logs and bans IPs that exceed configured rate of failed
#   auth attempts. The CLI lets you inspect, ban or unban.
# examples:
#   fail2ban-client status                # global summary
#   fail2ban-client status sshd           # one jail
#   fail2ban-client set sshd unbanip 1.2.3.4
#   fail2ban-client set sshd banip 1.2.3.4
#   fail2ban-client reload

run() {
    fail2ban-client status
    echo
    for j in $(fail2ban-client status | awk -F: '/Jail list/{gsub(",", "", $2); print $2}'); do
        echo "── $j ──"
        fail2ban-client status "$j"
    done
}
