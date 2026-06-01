#!/bin/bash

# Define the options
OPTIONS=" Lock\n Reboot\n Shutdown\n Logout\n Suspend"

# Pass options to walker in dmenu mode
CHOICE=$(echo -e "$OPTIONS" | walker --dmenu --placeholder "Power Menu")

# Execute action based on selection
case "$CHOICE" in
*Lock)
  # Change to your specific locker (e.g., hyprlock, swaylock)
  loginctl lock-session
  ;;
*Reboot)
  systemctl reboot
  ;;
*Shutdown)
  systemctl poweroff
  ;;
*Logout)
  # For Hyprland. Change if using a different compositor/WM
  hyprctl command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'
  ;;
*Suspend)
  systemctl suspend
  ;;
esac
