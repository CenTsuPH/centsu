#!/bin/bash
clear
echo "CenTsu - OS Launcher"
echo ""
echo " [1] Debian - Full PC"
echo " [2] Alpine - Light Browser"
echo " [3] Exit"
echo ""
sleep 3
read -p "Pili ka boss [1/2/3]: " choice

if [ "$choice" = "1" ]; then
  OS=debian
elif [ "$choice" = "2" ]; then
  OS=alpine
else
  echo "Exit muna boss"
  exit 0
fi

echo "Opening $OS..."
pkg install -y proot-distro pulseaudio
proot-distro install $OS

if [ "$OS" = "debian" ]; then
  proot-distro login debian -- bash -c "apt update && apt install -y xfce4 dbus-x11 pulseaudio pavucontrol firefox-esr"
else
  proot-distro login alpine -- sh -c "apk update && apk add xfce4 xfce4-terminal dbus-x11 firefox pulseaudio pavucontrol"
fi

pkill -f termux-x11 2>/dev/null
rm -rf /tmp/.X0-lock /tmp/.X11-unix
pulseaudio --kill 2>/dev/null
pulseaudio --start --exit-idle-time=-1
pacmd load-module module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1
termux-x11 :0 &
sleep 3
echo "Buksan mo na Termux:X11 at pindutin Start display!"
proot-distro login $OS -- env DISPLAY=:0 PULSE_SERVER=tcp:127.0.0.1 dbus-launch --exit-with-session startxfce4
