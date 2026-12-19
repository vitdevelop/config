#!/bin/bash
#set -e

# Builds and installs bspwm-rs (package bspwm-rs-git) from its source tree.
# Uses the tree in BSPWM_RS_DIR as it is, uncommitted changes included; clones it only if missing.
# Run it again to rebuild after a change.

INSTALL_DIR="$(dirname "$(readlink -f "$0")")"
BSPWM_RS_DIR="${BSPWM_RS_DIR:-$HOME/Workspace/wayland/bspwm-rs}"
BSPWM_RS_URL="https://github.com/vitdevelop/bspwm-rs.git"

# Load utils
source $INSTALL_DIR/utils.sh

###############################################################################
func_print "Installation of bspwm-rs" 4
###############################################################################

packages=(
base-devel
git
xorg-xwayland
xdg-desktop-portal-wlr
xdg-desktop-portal-gtk
)

func_iterate_install "${packages[@]}"

# rustup and not rust: install-software-dev.sh installs rustup, and the two conflict
if ! command -v cargo &> /dev/null; then
    func_install rustup
fi
if command -v rustup &> /dev/null && ! rustup default &> /dev/null; then
    rustup default stable
fi

if [ ! -d "$BSPWM_RS_DIR" ]; then
    git clone "$BSPWM_RS_URL" "$BSPWM_RS_DIR" || exit 1
fi

# -f: rebuild even if this version was packaged before (uncommitted changes keep the version)
# --nocheck: skip the test suite, it is for development
makepkg_args=(-sif --noconfirm --nocheck)
# a rustup installed from rustup.rs is unknown to pacman, so makepkg can't find cargo: skip its check
if [ -n "$(pacman -T cargo)" ]; then
    makepkg_args+=(-d)
fi

cd "$BSPWM_RS_DIR/packaging/arch" || exit 1
if ! makepkg "${makepkg_args[@]}"; then
    func_print "bspwm-rs has NOT been installed" 1
    exit 1
fi

###############################################################################

func_print "Software has been installed" 11
