#!/bin/bash
pkg update -y
pkg install -y zsh git figlet fastfetch eza

# Auto-Suggestion + Highlighting
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh-autosuggestions 2>/dev/null
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.zsh-syntax-highlighting 2>/dev/null

mkdir -p ~/.termux ~/.config/fastfetch
curl -s -o ~/.termux/colors.properties https://raw.githubusercontent.com/CenTsuPH/centsu/main/colors.properties
curl -s -o ~/.zshrc https://raw.githubusercontent.com/CenTsuPH/centsu/main/zshrc
curl -s -o ~/.config/fastfetch/config.jsonc https://raw.githubusercontent.com/CenTsuPH/centsu/main/config.jsonc
touch ~/.hushlogin
chsh -s zsh
termux-reload-settings
echo "Tapos na boss! Restart mo Termux mo"
