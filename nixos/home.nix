{ config, pkgs, ... }:

{
  imports = [
    ./modules/bash.nix
    ./modules/micro.nix
    ./modules/alacritty.nix
    ./modules/dunst.nix
    ./modules/rofi.nix
    ./modules/scripts.nix
  ];

  home.username = "soto";
  home.homeDirectory = "/home/soto";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
