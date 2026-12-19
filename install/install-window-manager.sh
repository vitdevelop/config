#!/bin/bash
#set -e

# Load utils
source ./utils.sh

# The login manager (greetd + regreet) is installed by install-greeter.sh

###############################################################################
func_print "Installation of window manager software" 4
###############################################################################

packages=(
archlinux-wallpaper
gammastep
materia-gtk-theme
nautilus
swaybg
kanshi wlr-randr wl-mirror wayvnc
grim
slurp
xdg-desktop-portal
swaylock
cliphist
wl-clipboard
otf-font-awesome
rofi
waybar
brightnessctl
)

func_iterate_install "${packages[@]}"

packages=(
rofi-pass
)

func_iterate_install_aur "${packages[@]}"

# wl-gammarelay-rs: brightness/gamma/temperature, replacement for wl-gammactl
#packages=(
#wl-gammarelay-rs
#)
#func_iterate_install_aur "${packages[@]}"

###############################################################################

func_print "Software has been installed" 11
