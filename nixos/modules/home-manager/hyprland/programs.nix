{ ... }:

{
  # Eigene Hyprland-Variablen für Standard-Programme (nutzbar in keybinds.nix & autostart.nix)
  wayland.windowManager.hyprland.settings = {
    "$terminal" = "alacritty";
    "$fileManager" = "nemo";
    "$menu" = "rofi -show drun";
  };
}
