#!/bin/bash
# Applies the config after a pull: links the machine's files and reloads the running
# bspwm-rs session. Run by install/hooks after `git pull`; safe to run by hand.
# Enable the hooks once per machine: git -C ~/.config config core.hooksPath install/hooks

CONFIG_DIR="$(dirname "$(dirname "$(readlink -f "$0")")")"
cd "$CONFIG_DIR" || exit

case "$(cat /sys/class/dmi/id/product_name 2>/dev/null)" in
	MacBook*) bash install/macbook/update_config.sh ;;
	*) mkdir -p bspwm-rs && ln -sf "$CONFIG_DIR/sxhkd/pc" bspwm-rs/sxhkdrc ;;
esac

# no session, or not reachable from here (ssh, console): the next login picks everything up
if ! command -v bspc-rs >/dev/null || ! bspc-rs query -M >/dev/null 2>&1; then
	echo "config applied, used at the next login"
	exit 0
fi

bspc-rs wm -r

# waybar reads its files only at start
if [ "$1" != --pulled ] || ! git diff --quiet ORIG_HEAD HEAD -- waybar 'install/*/waybar' 'install/*/bspwm-rs' 2>/dev/null; then
	[ -r bspwm-rs/session.env ] && . bspwm-rs/session.env
	bspc-rs wm --respawn waybar -c "${WAYBAR_CONFIG:-$CONFIG_DIR/waybar/config.jsonc}" -s "$CONFIG_DIR/waybar/style.css"
fi
echo "config applied"
