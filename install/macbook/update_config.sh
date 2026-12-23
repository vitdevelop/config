#!/bin/bash

# links the macbook session.env into ~/.config; it points bspwm, waybar and sxhkd at install/macbook
# (everything else is shared)
mkdir -p $HOME/.config/bspwm-rs
ln -sf $HOME/.config/install/macbook/bspwm-rs/session.env $HOME/.config/bspwm-rs/session.env
