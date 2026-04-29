#!/usr/bin/env bash

# Bash3lper.sh - Linux server tools
# Author : Erreur32
#  - inspired by grabsysinfo.sh from Vivek Gite
# Version is read from the VERSION file via header/lib/version.sh.

# Define variables
LSB="$(command -v lsb_release 2>/dev/null || echo /usr/bin/lsb_release)"

readonly PROGNAME=$(basename $0)
readonly PROGDIR=$(readlink -m $(dirname $0))
readonly PROGDIRSCRIPT="$(readlink -m $(dirname $0))/scripts"
readonly ARGS="$@"

## debug
# Note: avoid `set -e` here — the menu makes heavy use of `cmd1 && cmd2 || fallback`
# patterns and interactive `read` calls that would falsely trip errexit.
set -u -o pipefail
on_error() { echo "Error on or near line $1; exiting with status $2"; exit "$2"; }
#trap 'on_error ${LINENO} $?' ERR


############
Bash3lper="$(cd "$(dirname "$0")" && pwd)"
Bscripts="$Bash3lper/scripts"
Bscript=$(realpath "$0")

# Single source of truth for colors and shared helpers.
# shellcheck source=header
source "${Bash3lper}/header"
On_Red=$(tput setab 124)
On_Green=$(tput setab 28)

# Make sure only root can run our script
if [[ $EUID -ne 0 ]]; then
	echo "This script must be run as root" 1>&2
	exit 1
fi

# Detect the active network interface (overridable via BASH3LPER_IFACE).
detect_iface(){
	if [ -n "${BASH3LPER_IFACE-}" ]; then
		echo "${BASH3LPER_IFACE}"
		return 0
	fi
	local iface
	iface=$(ip route get 1.1.1.1 2>/dev/null | awk '{for (i=1;i<=NF;i++) if ($i=="dev") {print $(i+1); exit}}')
	if [ -z "$iface" ]; then
		iface=$(ip -br link show 2>/dev/null | awk '$1 != "lo" {print $1; exit}')
	fi
	echo "${iface:-eth0}"
}

require_cmd(){
	# Print an error and pause if the command is missing. Returns non-zero if absent.
	if ! command -v "$1" >/dev/null 2>&1; then
		echo -e "\n   ${RED}'$1' is not installed${NOC}"
		[ -n "${2-}" ] && echo -e "   Install with: ${YELLOW}$2${NOC}"
		pause
		return 1
	fi
	return 0
}

# pause(), pause_quit(), write_header(), write_header_acsii() are inherited
# from the sourced `header` file. The version banner uses BASH3LPER_VERSION
# defined there; alias `version` for compatibility with messages below.
version="${BASH3LPER_VERSION}"

check_root() {
	if [[ $EUID -ne 0 ]]; then
		echo -e "\n   ${RED}This script must be run as root${NOC}\n\n"
		exit 1
	fi
}

# Main menu
main_menu() {
	write_header
	write_header " M A I N - M E N U "
	echo -e "${NOC}\n"
    echo -e "${GRIS}|${NOC}  1  ${GRIS}|${NOC}  Info    - System   ${GRIS}(Some info about your system)"
    echo -e "${GRIS}|${NOC}  2  ${GRIS}|${NOC}  Tools   - System   ${GRIS}(Tools list system)"
	echo -e "${GRIS}|${NOC}  3  ${GRIS}|${NOC}  Upgrade - System   ${GRIS}(Check missing packages system)${NOC}"
    echo -e "${GRIS}|${NOC}  4  ${GRIS}|${NOC}  Misc    - Tools    ${GRIS}(...) "
    echo -e "${GRIS}|${NOC}  5  ${GRIS}|${NOC}  Scripts - Tools    ${GRIS}(Scripts list) "
    echo ""
    echo -e "${GRIS}|${NOC}  b  ${GRIS}|${NOC}  Browser terminal"
	echo -e "\n\n${GRIS} ------------ ${NOC}</>${GRIS} -------------"
	echo -e "${GRIS}|  ${NOC}d${GRIS}  |  Bash3lper mode dialog |"
	echo -e " ----- ------------------------ "
	echo -e "${GRIS}|  ${NOC}i${GRIS}  |  Bash3lper info        |"
	echo -e " ----- ------------------------ "
	echo -e "${GRIS}|    (${YELLOW}0${GRIS} or ${YELLOW}Enter${GRIS}) to ${NOC}exit${GRIS}      |"
	echo -e "${GRIS} ------------ ${NOC}</>${GRIS} -------------${NOC}\n"
}

# Purpose - Get input via the keyboard and make a decision using case..esac

read_input() {
	echo -e "\e[38;5;202m "
	local c
	read -r -p "  Enter your choice ${NOC} -> " c
	case $c in
	1) system_menu ;;
	2) tools_menu ;;
        3) maj_system ;;
	4) misc_menu ;;
	5) clear
#	   $dirnamescript/scripts/bashelper_list-script.sh
           $Bash3lper/scripts/bashelper_list-script.sh
	   ;;
	b) url="https://git.echosystem.fr/Erreur32/Bash3lper"
	   if command -v xdg-open >/dev/null 2>&1 && [ -n "${DISPLAY-}" ]; then
		   xdg-open "$url" >/dev/null 2>&1 &
	   elif command -v sensible-browser >/dev/null 2>&1 && [ -n "${DISPLAY-}" ]; then
		   sensible-browser "$url"
	   else
		   echo -e "\n  Repo: ${YELLOW}$url${NOC}\n  (no graphical browser available in this session)"
		   pause
	   fi
	   ;;
	i) show_info_bash3lper
	   pause
	   ;;
	d) /bin/bash "${Bash3lper}/Bash3lper-dial.sh"
	   exit 0
	   ;;
	0) echo -e "\n   Thanks to using \e[38;5;184mBash3lper ${NOC} "
	   exit 0
	   ;;
	"") echo -e "\n   Thanks to using \e[38;5;184mBash3lper ${NOC} "
	    exit 0
	    ;;
	*) echo -e "\e[38;5;202m  Please select a valid menu entry. ${NOC}"
	   pause
	   ;;
	esac
}

#################   system menu   ##########################
system_menu() {
	option=0
	until [ "$option" = "q" ]; do
		write_header
		write_header " I N F O - S Y S T E M "
		echo -e "${NOC}\n"
		echo -e "|  1  |  Operating system info"
		echo -e "|  2  |  Network info"
		echo -e "|  3  |  Who is online"
		echo -e "|  4  |  Last logged in users"
		echo -e "|  5  |  Check big file"
                echo -e "|  6  |  All USer Crontab (root)"
                echo -e "|  7  |  All (quick) stat"
		echo -e "\n\n --------- </> ----------"
		echo -e "|  0  | Return Main Menu ${NOC}"
		echo -e "|  q  |${RED} Exit ${NOC}"
		echo -e "\e[38;5;202m "
		local option
		read -r -p "  Enter your choice ${NOC} -> " option
		echo -e "\n\n"
		case $option in
		1) os_info
		   ;;
		2) net_info
		   ;;
		3) user_info "who"
		   ;;
		4) user_info "last"
		   ;;
		5) clear
		   /usr/bin/duf ; echo -e "/n"
		   show_check_file
		   ;;
        6) clear
		   $Bash3lper/scripts/bashelper_show-crontab.sh
#                   $Bscripts/bashelper_show-crontab.sh
		   pause
           ;;
        7) clear
	       $Bash3lper/scripts/bashelper_Monitor32.sh -a
#                    $dirnamescript/scripts/bashelper_Monitor32.sh -a
            pause
           ;;
		0) clear
		   break
		   ;;
		q) clear
		   exit 0
		   ;;
		"")
		    clear
		    break
		    ;;
		*)
		    echo -e "\n \e[38;5;202m  Please select valid value. ${NOC}"
		    pause
		    ;;
		esac
	done
}

#################   TOOLS MENU   ##########################

tools_menu() {
	option=0
	until [ "$option" = "q" ]; do
		write_header
		write_header " T O O L - S Y S T E M "
		echo -e "${NOC}"
		echo -e "         ${GRIS}MONITORING SYSTEM${NC}"
		echo -e "|  1   |  Bashtop     "
		echo -e "|  2   |  Glances"
		echo -e "|  3   |  Htop"
		echo -e "|  4   |  gtop"
		echo -e "|  5   |  watch Sensors"
		echo -e "|  6   |  s-tui"
		echo -e "|  7   |  Vtop"
		echo -e "|  8   |  btop"
		echo -e "\n         ${GRIS}Network${NOC}"
		local _iface; _iface=$(detect_iface)
		echo -e "|  14  |  nload (${_iface})"
		echo -e "|  15  |  iftop"
		echo -e "|  16  |  nethogs (${_iface})"
		echo -e "|  17  |  bmon"
		echo -e "|  18  |  speedometer (${_iface})"
		echo -e "|  19  |  vnstat "
		echo -e "|  10  |  netwatch (${_iface})"
		echo -e "| 666  |  More info "

		echo -e "\n  (press q to return here)"
		echo -e "|  11  |  ttyload"
		echo -e "|  12  |  netload (${_iface})"
		echo -e "\n         ${GRIS}MORE${NOC}"
		echo -e "|  D   |  Disk tools     (ncdu, duf, lsof)"
		echo -e "|  L   |  Logs           (journalctl, dmesg, multitail, lnav)"
		echo -e "|  N   |  Network diag   (ss, mtr, dig, traceroute, nmap, tcpdump)"
		echo -e "|  S   |  Security       (fail2ban, ufw, failed services, last/lastb, w)"
		echo -e "\n --------- </> ----------"
		echo -e "|  0   |  Return Main Menu ${NOC}"
		echo -e "|  q   | ${RED} Exit ${NOC}"
		echo -e "\e[38;5;202m "
		local option
		read -r -p "  Enter your choice ${NOC} -> " option
		echo -e "\n"
		case $option in
		1)	clear
			"${Bscripts}/bashelper_bashtop.sh"
			;;
		2)	clear
			glances
			;;
		3)	clear
			htop
			bash "${Bash3lper}/Bash3lper.sh"
			;;
		4)	clear
			show_gtop
			;;
		5)	clear
			watch -n 1 -d /usr/bin/sensors
			trap ''
			;;
		6)	clear
			s-tui
			;;
		7)	clear
			show_vtop
			;;
		8)	clear
			require_cmd btop "apt install btop" && btop
			;;
		D|d)	clear
			disk_menu
			;;
		L|l)	clear
			logs_menu
			;;
		N|n)	clear
			netdiag_menu
			;;
		S|s)	clear
			security_menu
			;;
			#     6) clear ; $Bscripts/nmon.sh ;;
		14)	clear
			nload "$(detect_iface)"
			;;
		15)	clear
			iftop -i "$(detect_iface)"
			;;
		16)	clear
			nethogs -p "$(detect_iface)"
			;;
		17)	clear
			show_bmon
			;;
		18)	clear
			_i=$(detect_iface)
			speedometer -r "$_i" -t "$_i"
			;;
		19)     clear
			write_header
			vnstat -s
			vnstat -t
			vnstat -m
			pause
			;;
		10)	clear
			netwatch -e "$(detect_iface)"
			;;
		11)	clear
			ttyload
			trap 'break' EXIT
			;;
		12)	clear
			netload "$(detect_iface)"
			;;
		0)      break
                        ;;
		q)	clear
			exit 0
			;;
		*)	echo -e "\n \e[38;5;202m  Please select valid value. ${NOC}"
			unset REPLY
			;;
		esac
	done
}

#################   DISK MENU   ##########################
disk_menu() {
	option=0
	until [ "$option" = "q" ]; do
		write_header
		write_header " D I S K - T O O L S "
		echo -e "${NOC}\n"
		echo -e "|  1  |  ncdu                (interactive disk usage)"
		echo -e "|  2  |  duf                 (filesystem overview)"
		echo -e "|  3  |  df -h               (mounted filesystems)"
		echo -e "|  4  |  Top 10 big files /var/log"
		echo -e "|  5  |  lsof open files     (per process)"
		echo -e "\n --------- </> ----------"
		echo -e "|  0  |  Return ${NOC}"
		echo -e "|  q  |${RED} Exit ${NOC}"
		echo -e "\e[38;5;202m "
		local option
		read -r -p "  Enter your choice ${NOC} -> " option
		echo -e "\n"
		case $option in
		1) clear; require_cmd ncdu "apt install ncdu" && ncdu / ;;
		2) clear; require_cmd duf "apt install duf" && duf; pause ;;
		3) clear; df -hT; pause ;;
		4) clear; show_check_file ;;
		5) clear; require_cmd lsof "apt install lsof" && lsof | less ;;
		0|"") break ;;
		q) clear; exit 0 ;;
		*) echo -e "\e[38;5;202m  Please select valid value. ${NOC}"; pause ;;
		esac
	done
}

#################   LOGS MENU   ##########################
logs_menu() {
	option=0
	until [ "$option" = "q" ]; do
		write_header
		write_header " L O G S "
		echo -e "${NOC}\n"
		echo -e "|  1  |  journalctl -xe       (recent system logs)"
		echo -e "|  2  |  journalctl -f        (follow live)"
		echo -e "|  3  |  journalctl -p err -b (errors since boot)"
		echo -e "|  4  |  dmesg -T             (kernel ring buffer)"
		echo -e "|  5  |  multitail /var/log/syslog /var/log/auth.log"
		echo -e "|  6  |  lnav (log navigator)"
		echo -e "|  7  |  tail -f /var/log/syslog"
		echo -e "\n --------- </> ----------"
		echo -e "|  0  |  Return ${NOC}"
		echo -e "|  q  |${RED} Exit ${NOC}"
		echo -e "\e[38;5;202m "
		local option
		read -r -p "  Enter your choice ${NOC} -> " option
		echo -e "\n"
		case $option in
		1) clear; require_cmd journalctl "" && journalctl -xe ;;
		2) clear; require_cmd journalctl "" && journalctl -f ;;
		3) clear; require_cmd journalctl "" && journalctl -p err -b; pause ;;
		4) clear; dmesg -T | less ;;
		5) clear; require_cmd multitail "apt install multitail" && multitail /var/log/syslog /var/log/auth.log ;;
		6) clear; require_cmd lnav "apt install lnav" && lnav ;;
		7) clear; tail -f /var/log/syslog ;;
		0|"") break ;;
		q) clear; exit 0 ;;
		*) echo -e "\e[38;5;202m  Please select valid value. ${NOC}"; pause ;;
		esac
	done
}

#################   NET DIAG MENU   ##########################
netdiag_menu() {
	option=0
	until [ "$option" = "q" ]; do
		write_header
		write_header " N E T - D I A G "
		echo -e "${NOC}\n"
		echo -e "|  1  |  ss -tulpn        (listening sockets)"
		echo -e "|  2  |  mtr <host>       (traceroute + ping)"
		echo -e "|  3  |  dig <name>       (DNS lookup)"
		echo -e "|  4  |  traceroute <host>"
		echo -e "|  5  |  nmap localhost   (local open ports)"
		echo -e "|  6  |  tcpdump on $(detect_iface)"
		echo -e "|  7  |  ping -c 4 <host>"
		echo -e "|  8  |  curl -I <url>    (HTTP head)"
		echo -e "\n --------- </> ----------"
		echo -e "|  0  |  Return ${NOC}"
		echo -e "|  q  |${RED} Exit ${NOC}"
		echo -e "\e[38;5;202m "
		local option target
		read -r -p "  Enter your choice ${NOC} -> " option
		echo -e "\n"
		case $option in
		1) clear; require_cmd ss "apt install iproute2" && ss -tulpn; pause ;;
		2) clear; require_cmd mtr "apt install mtr-tiny" || continue
		   read -r -p "  Host: " target; [ -n "$target" ] && mtr "$target" ;;
		3) clear; require_cmd dig "apt install dnsutils" || continue
		   read -r -p "  Name: " target; [ -n "$target" ] && dig "$target"; pause ;;
		4) clear; require_cmd traceroute "apt install traceroute" || continue
		   read -r -p "  Host: " target; [ -n "$target" ] && traceroute "$target"; pause ;;
		5) clear; require_cmd nmap "apt install nmap" && nmap localhost; pause ;;
		6) clear; require_cmd tcpdump "apt install tcpdump" && tcpdump -i "$(detect_iface)" -n -c 50; pause ;;
		7) clear; read -r -p "  Host: " target; [ -n "$target" ] && ping -c 4 "$target"; pause ;;
		8) clear; read -r -p "  URL: " target; [ -n "$target" ] && curl -I "$target"; pause ;;
		0|"") break ;;
		q) clear; exit 0 ;;
		*) echo -e "\e[38;5;202m  Please select valid value. ${NOC}"; pause ;;
		esac
	done
}

#################   SECURITY MENU   ##########################
security_menu() {
	option=0
	until [ "$option" = "q" ]; do
		write_header
		write_header " S E C U R I T Y "
		echo -e "${NOC}\n"
		echo -e "|  1  |  fail2ban-client status"
		echo -e "|  2  |  ufw status verbose"
		echo -e "|  3  |  systemctl --failed       (failed services)"
		echo -e "|  4  |  last -F                  (recent logins)"
		echo -e "|  5  |  lastb -F                 (failed logins)"
		echo -e "|  6  |  w                        (active sessions)"
		echo -e "|  7  |  who -a"
		echo -e "\n --------- </> ----------"
		echo -e "|  0  |  Return ${NOC}"
		echo -e "|  q  |${RED} Exit ${NOC}"
		echo -e "\e[38;5;202m "
		local option
		read -r -p "  Enter your choice ${NOC} -> " option
		echo -e "\n"
		case $option in
		1) clear; require_cmd fail2ban-client "apt install fail2ban" && fail2ban-client status; pause ;;
		2) clear; require_cmd ufw "apt install ufw" && ufw status verbose; pause ;;
		3) clear; systemctl --failed; pause ;;
		4) clear; last -F | head -30; pause ;;
		5) clear; lastb -F | head -30; pause ;;
		6) clear; w; pause ;;
		7) clear; who -a; pause ;;
		0|"") break ;;
		q) clear; exit 0 ;;
		*) echo -e "\e[38;5;202m  Please select valid value. ${NOC}"; pause ;;
		esac
	done
}

#########################################
misc_menu() {
	option=0
	until [ "$option" = "q" ]; do
		write_header
		write_header " MISC - tool "
		echo -e "${NOC}\n"
		echo -e "|  1   |  ${ORANGE}HACK${NOC}"
		echo -e "|  2   |  ${YELLOW}MOTDs32${NOC}"
		echo -e "|  22  |  Find top 10 big file /log"
                echo -e "|  3   |  Find Big File"
		echo -e "|  33  |  Clock - time"
		echo -e "| cro  |  All USer Crontab (root)"
		echo -e "\n\n --------- </> -----------"
		echo -e "|  0   | Return Main Menu ${NOC}"
		echo -e "|  q   |${RED} Exit ${NOC}"
		echo -e "\e[38;5;202m "
		local option
		read -r -p "  Enter your choice ${NOC} -> " option
		echo -e "\n"
		case $option in
		1)	clear
			$Bscripts/bashelper_redhawk.sh
			misc_menu
			;;
		2)	check_motds32
			;;
                22)      echo "todo!"
                        ;;
                3)      clear
	                show_check_file
	                ;;
		33)	clear
			$Bscripts/bashelper_clock.sh
			misc_menu
			;;
		0)	clear
			break
			;;
		q)	clear
			exit 0
			;;
		*)	clear
			echo -e "\e[38;5;202m  Please select valid value.${NOC}"
			;;
		esac
	done
}

############################################
maj_system() {
	option=0
	until [ "$option" = "q" ]; do
		write_header
		write_header " M A J - S Y S T E M "
		echo -e "${NOC} \n "
		echo -e "|  1  | APT update only"
		echo -e "|  2  | ${ORANGE}APT Installation ${NOC}"
		echo -e "|  3  | Install all essential"
		echo -e "|  4  | List package installed"
		echo -e "|  5  | Updatedb"
		echo -e "\n --------- </> -----------\n"
		echo -e "|  10 | Add .bashrc path"
		echo -e "|  11 | Del .bashrc path"
		echo -e "|  20 | FIX file (root right)"
		echo -e "\n\n --------- </> -----------\n"
                echo -e "|  00 | Check bashrc ${NOC}"
		echo -e "|  0  | Return Main Menu ${NOC}"
		echo -e "|  q  |${RED} Exit ${NOC}"
		echo -e "\e[38;5;202m "
		local option
		read -r -p "  Enter your choice ${NOC} -> " option
		echo -e "\n"
		case $option in
		1)	check_root
			$Bscripts/bashelper_apt-update.sh
#			show_info_Aide
			;;
		2)	check_root
			$Bscripts/bashelper_apt-upgrade.sh
#			show_info_Aide
			;;
		3)	check_root
			$Bscripts/bashelper_apt-dependencies.sh
#			show_info_Aide
			;;
		4)      $Bscripts/bashelper_apt-check-installed.sh
			;;
		5)      updatedb_do
			;;
	   10)	add_path
			echo " Put manually in your .bashrc (after path line) :  export PATH=/usr/local/bin:/usr/bin:/bin:$Bash3lper "
#			show_info_Aide
			;;
       00)     check_bashrc
			;;
		11)	remove_path
#			show_info_Aide
			;;
		20)	$Bscripts/bashelper_fix_owner.sh
#			show_info_Aide
			;;
		0)	clear
			break
			;;
		q)	clear
			exit 0
			;;
		*) echo -e "\e[38;5;202m  Please select valid value. ${NOC}" ;;
		esac
	done
}

updatedb_do() {
	write_header
	write_header " updatedb  - UPDATE "
	echo -e "\n updated is dependant to locate function, eg: locate Bash3lper\n\n"
	echo -e "updatdb inprogress ... please wait!" && updatedb
	echo -e " ${GREEN} OK"
	pause
}

check_bashrc() {
write_header
write_header " P A T H - A L I A S "

if [ $(grep -c "Bash3lper.sh" ~/.bashrc) == 0 ]; then
        #   echo -e "${RED}   Code bash not found"
        echo -e "alias bashelper=\"$Bash3lper/Bash3lper.sh\"" >> ~/.bashrc
	echo -e "\n\n  Check PATH:  $PROGDIRSCRIPT"
        echo -e "export PATH=\$PATH:$PROGDIRSCRIPT" >> ~/.bashrc
        echo -e "\n  \e[0m >>\e[50;3m  alias=\"$Bash3lper/Bash3lper.sh\" \e[0m\n"
        echo -e "  ${NOC}[\e[32m✔${NOC}] \e[1;30m Code added in bashrc OK!\n"
        source ~/.bashrc && export PATH
	pause
else

        echo -e "\n\n Check PATH:  $PROGDIRSCRIPT\n"
        echo -e "  PATH bashelper ok!  [\e[32m✔${NOC}]"
	pause
fi
}



add_path() {
write_header
write_header " P A T H - S Y S T E M "

echo -e "\n \e[48;3m  -Script path: ${NOC}$Bash3lper\n"
# if no path - add this
#if [ -z "${PATH-}" ]; then export PATH=/usr/local/bin:/usr/bin:/bin:$Bash3lper; fi

if  grep -qinE "Bash3lper" ~/.bashrc  ; then
#          echo -e "\n  \e[0m >>\e[50;3m export PATH=$PATH$Bash3lper \e[0m\n${NOC}"
#          if [ -z "${PATH-}" ]; then export PATH=/usr/local/bin:/usr/bin:/bin:$Bash3lper; fi
#          echo -e "  \e[0m >>\e[50;3m  alias=\"$Bash3lper/Bash3lper.sh\" \e[0m\n"
#          echo -e "  ${NOC}[\e[32m✔${NOC}] \e[1;30m Code added in bashrc OK!\n"
           echo -e "✅ Code .bashrc OK"
           echo $PROGDIR
        else
          echo -e "alias bashelper=\"$Bash3lper/Bash3lper.sh\"" >> ~/.bashrc
          echo -e "\n  \e[0m >>\e[50;3m export PATH=$PATH$Bash3lper \e[0m\n${NOC}"
          if [ -z "${PATH-}" ]; then export PATH=/usr/local/bin:/usr/bin:/bin:$Bash3lper; fi
          echo -e "export PATH=\$PATH:$Bash3lper" >> ~/.bashrc
          echo -e "  \e[0m >>\e[50;3m  alias=\"$Bash3lper/Bash3lper.sh\" \e[0m\n"
          echo -e "  ${NOC}[\e[32m✔${NOC}] \e[1;30m Code added in bashrc OK!\n"

#          echo -e "export PATH=\$PATH:$Bash3lper" >> ~/.bashrc
#          echo -e "  \e[0m >>\e[50;3m  alias=\"$Bash3lper/Bash3lper.sh\" \e[0m\n"
#          echo -e "  alias bashelper=\"$Bash3lper/Bash3lper.sh\"" >> ~/.bashrc
#          echo -e "  ${NOC} [\e[32m✔${NOC}]  -->\e[34m Path added in .bashrc: \e[38;5;2mOK\e[0m \n"
#          echo -e "\n\e[48;3m  Your new path is: ${NOC}"
#          echo -e "  $PATH"
fi
#source  ~/.bashrc
#echo -e "\n  add path to your .bashrc $GREEN OK ${NOC}"

  pause && source  ~/.bashrc && export PATH
}


remove_path (){
write_header
write_header " P A T H - S Y S T E M "

if (whiptail --title " Yes / No" --yesno "Remove path in your .bashrc ?" 10 60) then
# make backup of your .bashrc
cp  ~/.bashrc  ~/.bashrc_backup
 echo -e "\n ${YELLOW}  backup of your .bashrc  DONE! \n"


  echo -e "\n${GRIS} --------- </> ---------- ${NOC}\n"
  echo -e "\n    -  remove path in your .bashrc \n"
  echo -e "${GRIS} --------- </> ---------- ${NOC}\n"

  if [ `grep -c Bash3lper ~/.bashrc` == 0 ]
     then
      echo -e "\n ${RED}   Code bash not found - or already removed!\n   ${GREEN}    All GOOD !\n\n"
        pause
     else
      sed -i '/Bash3lper/d' ~/.bashrc
      echo -e "\e[92m Code .bashrc removed.\n\e[0m"
      echo -e " ${GREEN} all GOOD !"
      echo -e "${YELLOW}To reload your bash now type: ${GRIS} source  ~/.bashrc${NOC}"
      pause
 #    source  ~/.bashrc
     echo -e "\e[1;30m Check\n  \e[0m>>\e[50;3m export PATH=$PATH \e[0m<<\n\n"
   # relaod bashrc
   # grep -n  'Bash3lper' ~/.bashrc
     fi
#    echo -e "\n${RED}  Already removed! ${NOC}- ${GREEN} all GOOD !${NOC}2"
  else
   echo -e "\n ${RED} No change ! quit"
 pause
  fi

}



################################
# System menu
show_check_file() {
	write_header
	write_header " DUF + FIND top 10 big file - /var/log   "
	echo -e "\n\n${GRIS} --------- </> ---------- ${NOC}\n"
	# duf
# Vérifier si la commande 'curl' est installée
if ! which duf > /dev/null; then
    echo "La dépendance curl n'est pas installée."
    read -p "Voulez-vous l'installer maintenant? (y/n) " choice
    if [ "$choice" = "y" ]; then
        sudo apt-get install duf
    else
        echo "Installation annulée."
    #    exit 1
    fi
fi

	/usr/bin/duf
	echo ""
	echo -e " Check Big file ... please wait"
	echo ""
	find /var/log/ -type f -exec du -s {} \; | sort -n | tail -n 10
	pause
}

#################################
# TOOLS menu

check_motds32() {
#        write_header
#        write_header " MOTDs32   "
	if [ -f /usr/bin/motds32 ]; then
		/usr/bin/motds32 -s
pause
	else
		echo "MOTDS32 not installed , installation in progress... please wait!"
#		cd /tmp
#		git clone https://git.echosystem.fr/Erreur32/MOTDs32.git
#		cd /tmp/MOTDs32 && ./install.sh
pause
	fi
}

show_check_bmon() {
	dpkg-query -l bmon | grep bmon
}

show_bmon() {
	if [ -n show_check_bmon ]; then
		#    echo "ok bmon is installed"
		/usr/bin/bmon
	else
		echo "bmon not installed , installation in progress... please wait!"
		echo "apt-get install bmon"
		apt-get install bmon
	fi
}
#######
show_check_glances() {
	dpkg-query -l glances | grep glances
}

show_glances() {
	if [ -n show_check_glances ]; then
		#    echo "ok bmon is installed"
		/usr/bin/bmon
	else
		echo "Glances not installed , installation in progress... please wait!"
		echo "curl -L https://bit.ly/glances | /bin/bash"
		curl -L https://bit.ly/glances | /bin/bash
	fi
}

######
show_check_vtop() {
	if [ -f /usr/bin/vtop ]; then
		/usr/bin/vtop
	else
		echo "$FILE not installed , installation in progress... please wait!"
		npm install -g vtop || echo "npm need to be installed"
	fi
}

show_vtop() {
	if [ -f /usr/local/bin/vtop ]; then
		#    echo "wheris vtop is installed"
		#whereis vtop
		/usr/local/bin/vtop
	else
		echo "Vtop not installed , installation in progress... please wait!"
		echo "npm install -g vtop"
		npm install -g vtop || echo "npm need to be installed"
	fi
}
#######
show_check_gtop() {
	dpkg-query -l bmon | grep gtop
}

show_gtop() {
	if [ -n show_check_gtop ]; then
		#    echo "ok bmon is installed"
		/usr/bin/gtop
	else
		echo "gtop not installed , installation in progress... please wait!"
		echo "npm install gtop -g"
		npm install gtop -g
	fi
}

# Purpose - Get info about your operating system
os_info() {
	clear
	write_header
	write_header " System information "
	echo -e "\n\n"
	echo -e " Operating system :$GREEN $(uname) ${NOC}"
	if [ -x "$LSB" ]; then
		"$LSB" -a
	else
		echo " $LSB command is not installed (set \$LSB variable)"
	fi
	echo ""
        #	pause
# host_info ()
	local dnsips=$(sed -e '/^$/d' /etc/resolv.conf | awk '{if (tolower($1)=="nameserver") print $2}')
        echo -e "\n Hostname :$GREEN $(hostname -s)${NOC}"
        echo -e " DNS domain :$GREEN $(hostname -d)${NOC}"
        echo -e " Fully qualified domain name :$GREEN $(hostname -f)${NOC}"
        echo -e " Network address (IP) :$GREEN  $(hostname -I 2>/dev/null || hostname -i)${NOC}"
        echo -e " DNS name servers (DNS IP) :$GREEN ${dnsips}${NOC}"
       #       pause
# meminfo ()
        echo -e "\n\n  $GREEN Free memory ${NOC}"
        free -m
        echo -e "\n  $GREEN Virtual memory statistics  ${NOC}"
        vmstat
        echo -e "\n  $GREEN Top 5 memory eating process ${NOC}"
        ps auxf | sort -nr -k 4 | head -5 && pause
        echo ""
        pause
}

# Purpose - Get info about host such as dns, IP, and hostname
host_info() {
	write_header
	local dnsips=$(sed -e '/^$/d' /etc/resolv.conf | awk '{if (tolower($1)=="nameserver") print $2}')
	write_header " Hostname and DNS information ${NOC}"
	echo -e "\n\n Hostname :$GREEN $(hostname -s)${NOC}"
	echo -e " DNS domain :$GREEN $(hostname -d)${NOC}"
	echo -e " Fully qualified domain name :$GREEN $(hostname -f)${NOC}"
	echo -e " Network address (IP) :$GREEN  $(hostname -I 2>/dev/null || hostname -i)${NOC}"
	echo -e " DNS name servers (DNS IP) :$GREEN ${dnsips}${NOC}"
	pause
}

# Purpose - Network inferface and routing info
net_info() {
#	{
#		for ((i = 0; i <= 100; i += 20)); do
#			sleep 0.5s
#			echo $i
#		done
#	} | whiptail --gauge "Veuillez patienter ... Scan en cours" 6 60 0
	clear
	write_header
	# Prefer `ip` (iproute2) over deprecated `netstat`/`ifconfig`.
	local devices
	devices=$(ip -br link show 2>/dev/null | awk '{print $1}' | grep -v '^lo$')
	write_header " Network information "
	echo -e " \n\n"
	echo -e "  Total network interfaces found :\e[38;5;11m $(wc -w <<<${devices}) ${NOC}"
	echo -e ""
	echo -e "\e[38;5;8m---------------------------------------------------------------${NOC}"
	echo -e "$GREEN IP Addresses ${NOC} Information ${NOC}"
	echo -e "\e[38;5;8m---------------------------------------------------------------${NOC}"
	ip -4 address show
	echo ""
	echo -e "\e[38;5;8m---------------------------------------------------------------${NOC}"
	echo -e "$GREEN Network routing ${NOC}"
	echo -e "\e[38;5;8m---------------------------------------------------------------${NOC}"
	ip route
	echo ""
	echo -e "\e[38;5;8m---------------------------------------------------------------${NOC}"
	echo -e "$GREEN Interface traffic information ${NOC}"
	echo -e "\e[38;5;8m---------------------------------------------------------------${NOC}"
	ip -s link
	echo ""
	pause
}

# Purpose - Display a list of users currently logged on
#           display a list of receltly loggged in users
user_info() {
	echo -e " \n\n"
	{
		for ((i = 0; i <= 100; i += 25)); do
			sleep 0.4
			echo $i
		done
	} | whiptail --gauge "Veuillez patienter ... Scan en cours" 6 60 0

	local cmd="$1"
	case "$cmd" in
	who)
		write_header " Who is online "
		who -H
		pause
		;;
	last)
		write_header " List of last logged in users "
		last
		pause
		;;
	esac
}

# Purpose - Display used and free memory info
mem_info() {
	write_header " Free and used memory "
	echo -e " \n\n"
	free -m
	echo ""
	echo -e "*** $GREEN Virtual memory statistics  ${NOC}"
	vmstat
	echo ""
	echo -e "*** $GREEN Top 5 memory eating process ${NOC}"
	ps auxf | sort -nr -k 4 | head -5
	echo ""
	pause
}

show_info_bash3lper() {
	write_header
	write_header " S C R I P T -  I N F O "
	echo -e "\n${GRIS} --------- </> ---------- ${NOC}\n"
	echo -e "     Ｂａｓｈ３ｌｐｅｒ \n"
	echo -e "  Path script : $Bash3lper/ \n  Script Name : $0 \n    - Version : $version \n    - Author  : Erreur32 \n"
	echo -e "${GRIS} --------- </> ---------- ${NOC}\n"
	echo -e "  Bash3lper CLI"
#        echo -e "  cli enable: ./bash3lper -h (help) \n"
	echo -e "  ${GRIS} Usage:\n ${NOC}   bash3lper  --help (-h)${GRIS} :Display help message ${NOC}\n"
	echo -e "${GRIS} --------- </> ---------- ${NOC}\n"
	echo -e "  Kernel Info: $(uname -smr)"
	echo -e "  Shell: $SHELL ${NC}\n"

}

########################  - CLI    ###################################
show_cli() {
	write_header
	write_header "  C L I - info "
	echo -e "\n Bash3lper CLI"
	echo -e "$GRIS Usage:\n \$ bash3lper [arguments] ${NOC}\n"
	echo -e "Arguments:"
	echo -e "--help   (-h): Display this help message"
	echo -e "--update (-U): Update Bash3lper script"
	echo -e "--stat32 (-s): Stat32 show system stat"
	echo -e "--motds32(-m): show MOTD\n"
	echo -e "--info   (-i): Info script"
	echo -e "--version(-v): Show version\n"
}


################################################################
## CLI
read_cli() {
case "$@" in

-h | --help)
	show_cli
	exit 0
	;;
-i | --info)
	show_info_bash3lper
	exit 0
	;;
-U | --update)
	write_header
	write_header "  UPDATE  "
	echo -e "\n"
	exit 0
	;;
-v | --version)
	show_info_bash3lper
	exit 0
	;;
-m | --motds32)
	echo "Read motds32 file"
	cat /etc/motd
	exit 0
	;;
-s | --stat32)
	echo "Read motds32 file"
	/etc/motds32/Stats32
	exit 0
	;;
*)
	main_menu
	;;
   esac

}

################################################################
# ignore CTRL+C, CTRL+Z and quit singles using the trap
# trap '' SIGINT SIGQUIT SIGTSTP
trap "clear; exit" SIGHUP SIGINT SIGTERM
###############################
#function finish {
  # Your cleanup code here
#}
#trap finish EXIT
###############################
## main_menu logic
while true; do
	read_cli $ARGS
	clear
	main_menu  # display memu
	read_input # wait for user input
done


## EOF
