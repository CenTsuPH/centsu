#!/bin/bash
pkg update -y
pkg install zsh git figlet neofetch lolcat -y
mkdir -p ~/.termux
cp colors.properties ~/.termux/colors.properties
cp zshrc ~/.zshrc
touch ~/.hushlogin
chsh -s zsh
termux-reload-settings
echo "Tapos na boss! Restart mo Termux mo"
