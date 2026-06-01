#!/bin/bash

# Define the options
OPTIONS=" Hyprland\n Waybar\n Walker"

# Pass options to walker in dmenu mode
CHOICE=$(echo -e "$OPTIONS" | walker --dmenu --placeholder "Power Menu")

# Execute action based on selection
case "$CHOICE" in
*Hyprland)
  # Change to your specific locker (e.g., hyprlock, swaylock)
  kitty nvim ~/.config/hypr/
  ;;
*Waybar)
  kitty nvim ~/.config/waybar/
  ;;
*Walker)
  kitty sudo nvim /etc/xdg/walker/
  ;;
esac
