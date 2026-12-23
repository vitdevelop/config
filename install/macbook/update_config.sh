#!/bin/bash

# links the macbook session.env (it points bspwm and waybar at install/macbook) and hotkeys into ~/.config
# (everything else is shared)
mkdir -p $HOME/.config/bspwm-rs
ln -sf $HOME/.config/install/macbook/bspwm-rs/session.env $HOME/.config/bspwm-rs/session.env
ln -sf $HOME/.config/install/macbook/sxhkd/macbook $HOME/.config/bspwm-rs/sxhkdrc
