{ config, pkgs, ... }:
{
  imports = [
    ./modules/home-manager
  ];

  home.username = "soto";
  home.homeDirectory = "/home/soto";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
