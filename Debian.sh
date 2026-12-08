#!/bin/bash
clear
echo "=================================="
echo "  CenTsu - Debian PC Launcher"
echo "=================================="
echo ""
echo "Starting in 3 seconds..."
sleep 3
echo ""
read -p "Gusto mo ba i-run yung Debian PC? [y/n]: " choice

if [[ "$choice" == "y" || "$choice" == "Y" ]]; then
  echo "Opening Debian PC with Audio..."
  pkg install -y proot-distro termux-x11-nightly pulseaudio
  proot-distro install debian 2>/dev/null

  # Install Desktop + Audio sa loob ng Debian
  proot-distro login debian -- bash -c "apt update -y; apt install -y xfce4 xfce4-goodies dbus-x11 pulseaudio pavucontrol firefox-esr -y"

  # Audio Fix - Termux Side
  pkill -f "termux-x11" 2>/dev/null
  pulseaudio --kill 2>/dev/null
  pulseaudio --start --exit-idle-time=-1
  pacmd load-module module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1

  # Start Display
  termux-x11 :0 &
  sleep 2

  echo ""
  echo "Buksan mo na yung Termux:X11 app at pindutin Start display!"
  echo "May Audio na to boss!"

  # Pasok sa Debian PC with Audio
  proot-distro login debian -- env DISPLAY=:0 PULSE_SERVER=tcp:127.0.0.1 dbus-launch --exit-with-session startxfce4
else
  echo "Okay boss, hindi muna binuksan."
fi
