{ ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "hyprlang";

    # Wichtig: Muss false sein, weil du auf System-Ebene bereits withUWSM = true nutzt!
    systemd.enable = false;
  };

  imports = [
    ./autostart.nix
    ./environment-variables.nix
    ./hypridle.nix
    ./hyprlock.nix
    ./hyprpaper.nix
    ./input.nix
    ./keybinds.nix
    ./monitors.nix
    ./programs.nix
    ./settings.nix
    ./theme.nix
    ./window-rules.nix
    ./workspace-rules.nix
  ];
}

