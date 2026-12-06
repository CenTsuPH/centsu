#!/bin/bash
pkg update -y
pkg install zsh git figlet neofetch -y
mkdir -p ~/.termux
curl -s -o ~/.termux/colors.properties https://raw.githubusercontent.com/CenTsuPH/centsu/main/colors.properties
curl -s -o ~/.zshrc https://raw.githubusercontent.com/CenTsuPH/centsu/main/zshrc
touch ~/.hushlogin
chsh -s zsh
termux-reload-settings
echo "Tapos na boss! Restart mo Termux mo"
