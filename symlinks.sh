#!/usr/bin/env bash

# --- NIXOS ---
sudo ln -sf ~/Git/dotfiles/nixos/configuration.nix /etc/nixos/configuration.nix

# --- HYPRLAND ---
ln -s ~/Git/dotfiles/hypr ~/.config/hypr

# --- NEOVIM ---
ln -s ~/Git/dotfiles/nvim ~/.config/nvim

# --- SCRIPTS ---
ln -s ~/Git/dotfiles/Scripts ~/Scripts

# --- WAYBAR ---
ln -s ~/Git/dotfiles/waybar ~/.config/waybar

# --- QUICKSHELL ---
ln -s ~/Git/dotfiles/quickshell ~/.config/quickshell
