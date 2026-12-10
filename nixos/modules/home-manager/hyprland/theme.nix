{ ... }:

{
  wayland.windowManager.hyprland.settings = {
    # Rahmen, Abstände & Layout
    general = {
      gaps_in = 2;
      gaps_out = 0;
      border_size = 2;

      "col.active_border" = "rgba(333333aa)";
      "col.inactive_border" = "rgba(333333aa)";

      layout = "dwindle";
    };

    # Rundungen, Transparenz, Blur & Schatten
    decoration = {
      rounding = 20;
      rounding_power = 2;
      active_opacity = 1.0;
      inactive_opacity = 1.0;

      blur = {
        enabled = true;
        size = 3;
        passes = 1;
        vibrancy = 0.1696;
      };

      shadow = {
        enabled = false;
        range = 4;
        render_power = 3;
        color = "rgba(333333aa)";
      };
    };

    master = {
      new_status = "master";
    };

    # Animationen & Bezier-Kurven
    animations = {
      enabled = true;

      bezier = [
        "easeOutQuint,   0.23, 1,    0.32, 1"
        "easeInOutCubic, 0.65, 0.05, 0.36, 1"
        "linear,         0,    0,    1,    1"
        "almostLinear,   0.5,  0.5,  0.75, 1"
        "quick,          0.15, 0,    0.1,  1"
        "easy,           0.16, 1,    0.3,  1"
      ];

      # Animations-Zuweisungen
      animation = [
        "global,        1, 10,   default"
        "border,        1, 5.39, easeOutQuint"
        "windows,       1, 4.79, easy"
        "windowsIn,     1, 4.1,  easy,         popin 87%"
        "windowsOut,    1, 1.49, linear,       popin 87%"
        "fadeIn,        1, 1.73, almostLinear"
        "fadeOut,       1, 1.46, almostLinear"
        "fade,          1, 3.03, quick"
        "layers,        1, 3.81, easeOutQuint"
        "layersIn,      1, 4,    easeOutQuint, fade"
        "layersOut,     1, 1.5,  linear,       fade"
        "fadeLayersIn,  1, 1.79, almostLinear"
        "fadeLayersOut, 1, 1.39, almostLinear"
        "workspaces,    1, 1.94, almostLinear, fade"
        "workspacesIn,  1, 1.21, almostLinear, fade"
        "workspacesOut, 1, 1.94, almostLinear, fade"
        "zoomFactor,    1, 7,    quick"
      ];
    };
  };
}
