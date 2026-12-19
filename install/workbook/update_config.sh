#!/bin/bash

# links the workbook variants of the configs into ~/.config (everything else is shared)
mkdir -p $HOME/.config/bspwm-rs
ln -sf $HOME/.config/install/workbook/bspwm-rs/session.env $HOME/.config/bspwm-rs/session.env
