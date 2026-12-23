#!/bin/bash
#set -e

# Installs greetd + ReGreet (https://github.com/rharish101/ReGreet),
# ReGreet runs inside bspwm-rs.
# Needs bspwm-rs-git, run install-bspwm-rs.sh first
# (it installs bspwm-rs, bspc-rs, bspwm-rs-session and the bspwm-rs.desktop wayland-session entry)

INSTALL_DIR="$(dirname "$(readlink -f "$0")")"

# Load utils
source $INSTALL_DIR/utils.sh

###############################################################################
func_print "Installation of greetd and regreet" 4
###############################################################################

packages=(
greetd
greetd-regreet
imagemagick
)

func_iterate_install "${packages[@]}"

###############################################################################

func_print "Configuring greetd" 5

sudo install -d /etc/greetd/bspwm
sudo install -m 644 $INSTALL_DIR/greetd/config.toml /etc/greetd/config.toml
sudo install -m 644 $INSTALL_DIR/greetd/regreet.toml /etc/greetd/regreet.toml
# ReGreet has no blur option, so the background is blurred beforehand (raise 15 for more blur)
magick /usr/share/backgrounds/archlinux/landscape.jpg -blur 0x15 /tmp/greeter-background.jpg
sudo install -m 644 /tmp/greeter-background.jpg /etc/greetd/background.jpg
rm /tmp/greeter-background.jpg
sudo install -m 755 $INSTALL_DIR/greetd/bspwm/bspwmrc /etc/greetd/bspwm/bspwmrc
case "$(cat /sys/class/dmi/id/product_name 2>/dev/null)" in
    MacBook*) sudo install -m 644 $INSTALL_DIR/macbook/greetd/machine /etc/greetd/bspwm/machine ;;
esac

# Auto-unlock the gnome-keyring on login (needed by apps that store secrets there, e.g. some
# browsers); otherwise they'd prompt for the keyring password separately after login.
if ! grep -q pam_gnome_keyring.so /etc/pam.d/greetd 2>/dev/null; then
    sudo tee -a /etc/pam.d/greetd > /dev/null << 'PAM_EOF'
auth       optional     pam_gnome_keyring.so
session    optional     pam_gnome_keyring.so auto_start
PAM_EOF
fi

sudo systemctl enable greetd.service -f

###############################################################################

func_print "Software has been installed" 11
