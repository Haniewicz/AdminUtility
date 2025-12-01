#!/bin/bash
clear
echo "====== Script creation ======"
read -rp "Script name: " script_name

cd $HOME/AdminUtility/Scripts
mkdir -p "$script_name"
cd "$script_name"
touch "$script_name.sh"
chmod +x "$script_name.sh"
echo "#!/bin/bash" >> "$script_name.sh"
touch "$script_name.conf"

clear
echo "Do you want to create functions folder? (y/n)"
read -r create_functions

if [[ "$create_functions" == [yY] ]]; then
    mkdir -p "/functions"
else
fi

clear
echo "Do you want to open created script in nano editor now? (y/n)"
read -r open_editor

if [[ "$open_editor" == [yY] ]]; then
    nano "$script_name.sh"
else
fi

clear 
echo "Do you want to comeback to menu? (y/n) [n] means exit"
read -r comeback

if [[ "$comeback" == [yY] ]]; then
    clear
    globalMenu
else
    exit 0
fi