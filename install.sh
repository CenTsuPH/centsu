#!/bin/bash
pkg update -y
pkg install -y zsh git figlet neofetch fastfetch eza -y
mkdir -p ~/.termux ~/.config/fastfetch
curl -s -o ~/.termux/colors.properties https://raw.githubusercontent.com/CenTsuPH/centsu/main/colors.properties
curl -s -o ~/.zshrc https://raw.githubusercontent.com/CenTsuPH/centsu/main/zshrc
curl -s -o ~/.config/fastfetch/config.jsonc https://raw.githubusercontent.com/CenTsuPH/centsu/main/config.jsonc
touch ~/.hushlogin
chsh -s zsh
termux-reload-settings
echo "Tapos na boss! Restart mo Termux mo"
