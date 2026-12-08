#!/bin/bash
clear
echo "=================================="
echo "  CenTsu - OS Launcher"
echo "=================================="
echo ""
echo "  [1] Debian - Full PC"
echo "  [2] Alpine - Light Browser"
echo "  [3] Exit"
echo ""
echo "Starting in 3 seconds..."
sleep 3
echo ""
read -p "Pili ka boss [1/2/3]: " choice

if [[ "$choice" == "1" ]]; then
  OS="debian"
  echo "Opening Debian Full PC..."
elif [[ "$choice" == "2" ]]; then
  OS="alpine"
  echo "Opening Alpine Light Browser..."
else
  echo "Okay boss, exit muna."
  exit 0
fi

pkg install -y proot-distro termux-x11-nightly pulseaudio
proot-distro install $OS 2>/dev/null

if [[ "$OS" == "debian" ]]; then
  proot-distro login debian -- bash -c "apt update -y; apt install -y xfce4 xfce4-goodies dbus-x11 pulseaudio pavucontrol firefox-esr -y"
else
  proot-distro login alpine -- sh -c "apk update; apk add xfce4 xfce4-terminal dbus-x11 firefox pulseaudio pavucontrol -y"
fi

# Audio + Display Fix
pkill -f "termux-x11" 2>/dev/null
pulseaudio --kill 2>/dev/null
pulseaudio --start --exit-idle-time=-1
pacmd load-module module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1
termux-x11 :0 &
sleep 2

echo ""
echo "Buksan mo na Termux:X11 at pindutin Start display!"

if [[ "$OS" == "debian" ]]; then
  proot-distro login debian -- env DISPLAY=:0 PULSE_SERVER=tcp:127.0.0.1 dbus-launch --exit-with-session startxfce4
else
  proot-distro login alpine -- env DISPLAY=:0 PULSE_SERVER=tcp:127.0.0.1 dbus-launch --exit-with-session startxfce4
fi
