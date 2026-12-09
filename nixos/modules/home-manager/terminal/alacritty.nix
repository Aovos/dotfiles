{ pkgs, ... }:

{
  programs.alacritty = {
    enable = true;

    settings = {
      window = {
        opacity = 0.6;
        padding = {
          x = 20;
          y = 20;
        };
        dynamic_padding = true;
      };

      font = {
        size = 12.0;
        normal = {
          family = "Hack Nerd Font";
          style = "Regular";
        };
        bold = {
          family = "Hack Nerd Font";
          style = "Bold";
        };
        italic = {
          family = "Hack Nerd Font";
          style = "Italic";
        };
      };

      cursor = {
        blink_interval = 400;
        blink_timeout = 0;
        unfocused_hollow = false;
        thickness = 0.15;
        style = {
          shape = "Beam";
          blinking = "On";
        };
      };

      colors.selection = {
        text = "CellForeground";
        background = "#444444";
      };
    };
  };
}
