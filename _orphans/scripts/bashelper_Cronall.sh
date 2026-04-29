#!/usr/bin/env bash

#
# Check all cron for all user

#for user in $(cut -f1 -d: /etc/passwd); do crontab -u $user -l; done
#for user in $(cut -f1 -d: /etc/passwd); do echo $user; crontab -u $user -l; done
for user in $(cut -f1 -d: /etc/passwd); do crontab -u $user -l 2>/dev/null | grep -v '^#'; done

