#!/bin/sh

if [ -z "$TERM" ]; then
    x-terminal-emulator -- "$0"
    exit
fi

shell=~/.zshrc #Default shell config. If you use other, you need to change that in order of aliases to work.

mkdir -p ~/AdminUtility/Scripts
touch ~/AdminUtility/aliases.sh
if ! grep -Fxq "source ~/AdminUtility/aliases.sh" "$shell"; then
    echo "source ~/AdminUtility/aliases.sh" >> "$shell"
    echo "Aliases file added to shell config."
fi
cd ~/AdminUtility

function globalMenu(){
	
	echo "===== MENU ====="
	echo "1) Create script - All Scripts are stored in ~/AdminUtility/Scripts"
	echo "2) Add permanent alias - This script uses default bash config to store aliases. Change \$shell variable if you use other shell."
	echo "0) EXIT"
	echo "================"
	read -rp "Select: " choice

	case "$choice" in
		1)
			clear
		    source Functions/create_script.sh
		    ;;
		2)
		    source Functions/add_alias.sh
		    ;;
		0)
		    exit 0
		    ;;
		*)
		    echo "Invalid selection!"
		    ;;
	esac

}
globalMenu
sleep 100

