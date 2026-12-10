{ ... }:

{
  # Startprogramme beim Login in Hyprland
  # (Hinweis: hyprpaper und hypridle laufen gleich automatisch als systemd-Dienste über Home Manager)
  wayland.windowManager.hyprland.settings."exec-once" = [
    "systemctl --user start hyprpolkitagent"
    "hyprctl setcursor McMojave-cursors 24"
  ];
}
