#!/usr/bin/env bash

source bashelper_header

fix_owner (){
write_header
write_header " F I X - S Y S T E M "

echo -e "\n\e[92m"
/bin/ls -la "$Bash3lper"
echo -e "\n Apply good right file..."
chown -Rf "$USER:root" "$Bash3lper"
# u=rwX,go= : files lose go perms; X gives +x only on dirs (and on files already +x).
chmod -Rf u=rwX,go= "$Bash3lper"
/bin/ls -la "$Bash3lper"
echo -e "\n"
echo -e "   ${GREEN} all GOOD !"
 pause

}

fix_owner
