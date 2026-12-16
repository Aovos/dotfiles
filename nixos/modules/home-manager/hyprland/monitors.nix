{ ... }:

{
  wayland.windowManager.hyprland.settings = {
    monitor = [
      # Linker Docking-Monitor (HP E27 G5 - CNC40421XR) auf 75Hz & Position 0x0
      "desc:HP Inc. HP E27 G5 CNC40421XR,1920x1080@74.97,0x0,1"
      # Rechter Docking-Monitor (HP E27 G5 - CNC3510T39) auf 75Hz & Position 1920x0
      "desc:HP Inc. HP E27 G5 CNC3510T39,1920x1080@74.97,1920x0,1"
      # Andere unbekannte externe Monitore (Plug & Play Fallback)
      ",preferred,auto,1"
      # Laptop-Bildschirm (eDP-1)
      "eDP-1,preferred,auto,1"
    ];

    workspace = [
      # Linker Monitor (CNC40421XR): Workspaces 1 & 10
      "1, monitor:desc:HP Inc. HP E27 G5 CNC40421XR, default:true, persistent:true"
      "10, monitor:desc:HP Inc. HP E27 G5 CNC40421XR, persistent:true"

      # Rechter Monitor (CNC3510T39): Workspaces 2 bis 9
      "2, monitor:desc:HP Inc. HP E27 G5 CNC3510T39, default:true"
      "3, monitor:desc:HP Inc. HP E27 G5 CNC3510T39"
      "4, monitor:desc:HP Inc. HP E27 G5 CNC3510T39"
      "5, monitor:desc:HP Inc. HP E27 G5 CNC3510T39"
      "6, monitor:desc:HP Inc. HP E27 G5 CNC3510T39"
      "7, monitor:desc:HP Inc. HP E27 G5 CNC3510T39"
      "8, monitor:desc:HP Inc. HP E27 G5 CNC3510T39"
      "9, monitor:desc:HP Inc. HP E27 G5 CNC3510T39"
    ];

    # Laptop-Display automatisch deaktivieren/aktivieren beim Zu-/Aufklappen
    bindl = [
      ",switch:on:Lid Switch,exec,hyprctl keyword monitor \"eDP-1,disable\""
      ",switch:off:Lid Switch,exec,hyprctl keyword monitor \"eDP-1,preferred,auto,1\""
    ];
  };
}
