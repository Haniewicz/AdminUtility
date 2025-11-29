#!/bin/bash

if [ -z "$TERM" ]; then
    x-terminal-emulator -- "$0"
    exit
fi

shell=$HOME/.bashrc #Default shell config. If you use other, you need to change that in order of aliases to work.

mkdir -p $HOME/AdminUtility/Scripts
cd ~/AdminUtility

function globalMenu(){
	
	echo "===== MENU ====="
	echo "1) Create script - All Scripts are stored in $HOME/AdminUtility/Scripts"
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
		    echo "Selected: Add permanent alias"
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

