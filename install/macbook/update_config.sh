#!/bin/bash

# links the macbook variants of the configs into ~/.config (bspwmrc, sxhkdrc and rofi are shared)
mkdir -p $HOME/.config/bspwm-rs
ln -sf $HOME/.config/install/macbook/bspwm-rs/session.env $HOME/.config/bspwm-rs/session.env
ln -sf $HOME/.config/install/macbook/waybar/config.jsonc $HOME/.config/waybar/config.jsonc
