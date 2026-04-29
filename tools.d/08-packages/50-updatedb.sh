#!/usr/bin/env bash
# title:    updatedb
# desc:     Refresh the locate database
# requires: updatedb
# install:  apt install plocate
# tags:     packages,locate,index
# doc: |
#   Builds the database used by `locate`. plocate's database is at
#   /var/lib/plocate/plocate.db.
# examples:
#   updatedb
#   locate sshd_config
#   locate -i README              # case-insensitive
#   locate -c '*.conf'            # count matches

run() {
    echo "Updating locate database..."
    updatedb
    echo "Done."
}
