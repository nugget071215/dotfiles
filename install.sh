#!/bin/bash

#set -e

echo "Installing packages..."

if command -v pacman >/dev/null; then
  DISTRO="arch"
elif command -v apt >/dev/null; then
  DISTRO="debian"
elif command -v dnf >/dev/null; then
  DISTRO="fedora"
else
  echo "Distro is unsupported by these files. Wait for support or clone the repo."
  exit 1
fi
case "$DISTRO" in
  arch)
    sudo pacman -Syu
    sudo pacman -S --needed kitty neovim git i3 hyprland waybar cava cmatrix yazi
    cd ~
    git clone https://aur.archlinux.org/elephant-all-git.git
    cd ~/elephant-all-git
    makepkg -si --noconfirm
    cd ~
    git clone https://aur.archlinux.org/walker-git.git
    cd ~/walker-git
    makepkg -si --noconfirm
    cd ~
    ;;
  debian)
    sudo apt update
    sudo apt -y install kitty neovim git i3 hyprland waybar cava cmatrix yazi wofi
    echo "Walker and Elephant must be built from source, or change the launcher in the configuration file. (Located in ~/.config/hypr or in ~/.config/i3"
    echo "Hyprland may be unavaiable on this distro, so if it doesn't install then use i3 or compile from source."
    ;;
  fedora)
    sudo dnf update
    sudo dnf -y install kitty neovim git i3 hyprland waybar cava cmatrix yazi wofi
    echo "Walker and Elephant must be built from source, or change the launcher in the configuration file. (Located in ~/.config/hypr or in ~/.config/i3"
    echo "Hyprland may be unavaiable on this distro, so if it doesn't install then use i3, or compile from source."
    ;;
  esac
