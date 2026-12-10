{ ... }:

{
  wayland.windowManager.hyprland.settings = {
    monitor = [
      # Externe Monitore (Plug & Play)
      ",preferred,auto,1"
      # Laptop-Bildschirm (eDP-1)
      "eDP-1,preferred,auto,1"
    ];

    # Laptop-Display automatisch deaktivieren/aktivieren beim Zu-/Aufklappen
    bindl = [
      ",switch:on:Lid Switch,exec,hyprctl keyword monitor \"eDP-1,disable\""
      ",switch:off:Lid Switch,exec,hyprctl keyword monitor \"eDP-1,preferred,auto,1\""
    ];
  };
}
