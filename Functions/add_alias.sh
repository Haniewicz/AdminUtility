#!/bin/sh
cd ~/AdminUtility
read -rp "Alias name: " alias_name
read -rp "Alias command: " command
echo "alias $alias_name=\"$command\"" >> aliases.sh
source $shell