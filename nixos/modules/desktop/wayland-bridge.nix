{ pkgs, ... }:

{
  programs.dconf.enable = true;

  xdg.portal = {
    enable = true;
    config.common.default = [ "hyprland" "gtk" ];
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
}
