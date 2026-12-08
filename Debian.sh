#!/bin/bash
# CenTsu - 1 Click Debian OS

# Kung wala pang Debian, install muna
if [ ! -d $PREFIX/var/lib/proot-distro/installed-rootfs/debian ]; then
  pkg update -y
  pkg install -y proot-distro
  proot-distro install debian
fi

# Setup display sa loob ng Debian - isang beses lang
proot-distro login debian -- bash -c "
if [ ! -f ~/.config/fastfetch/config.jsonc ]; then
  apt update -y && apt install -y fastfetch zsh neofetch -y
  mkdir -p ~/.config/fastfetch
  cat > ~/.config/fastfetch/config.jsonc << 'FAST'
{
  \"logo\": { \"source\": \"debian\", \"padding\": { \"right\": 2 } },
  \"display\": { \"separator\": \" • \" },
  \"modules\": [
    { \"type\": \"title\", \"format\": \"CenTsu\" },
    \"os\",
    \"kernel\",
    \"uptime\",
    \"shell\",
    \"cpu\",
    \"memory\",
    \"disk\"
  ]
}
FAST
  echo 'clear' >> ~/.bashrc
  echo 'fastfetch' >> ~/.bashrc
  echo 'clear' >> ~/.zshrc
  echo 'fastfetch' >> ~/.zshrc
fi
"

# Auto Run - Pasok agad sa Debian
clear
echo "Starting Debian OS..."
proot-distro login debian
