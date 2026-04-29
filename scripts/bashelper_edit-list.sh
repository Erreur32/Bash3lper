#!/usr/bin/env bash

# Loads shared header (colors, paths) and defines edit_script for the script menu.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bashelper_header
source "${SCRIPT_DIR}/bashelper_header"
Bscripts="${Bash3lper}/scripts"

edit_script (){
  # Displays a list of files under scripts/ and opens the chosen file in nano.
write_header
write_header " Edition Script LIST "
 PS3="  Use '${BLUE}Number${NOC}' to select a ${BLUE}Script${NOC} or '${YELLOW}0${NOC}' to ${YELLOW}Return ${NOC}: "
 # Create a list of files to display (scripts tree)
 fileList=$(find "${Bscripts}/" -maxdepth 2 -type f)
 # Show a menu and ask for input, then invoke the editor on that file
  select fileName in $fileList
  do
    if [ -n "$fileName" ]; then
        nano "${fileName}"
    fi

   # leave the loop if the user says '0'
    if [[ "$REPLY" ==  0  ]]; then break; fi
   # complain if no file was selected, and loop to ask again
    if [[ "$filename" == "" ]]; then
        echo "'$REPLY' is not a valid number"
        continue
    fi

#    break
  done
unset REPLY
echo -e "\n"
}
