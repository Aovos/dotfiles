{ ... }:

let
  wallpaper = "${./wallpapers/wallpaper_black.png}";
in
{
  programs.hyprlock = {
    enable = true;

    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };

      background = [
        {
          monitor = "";
          path = wallpaper;
          blur_passes = 2;
          blur_size = 6;
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "280, 48";
          outline_thickness = 2;
          dots_size = 0.25;
          dots_spacing = 0.25;
          dots_center = true;
          outer_color = "rgba(333333aa)";
          inner_color = "rgba(181818ee)";
          font_color = "rgb(e0e0e0)";
          fade_on_empty = true;
          placeholder_text = "<i>Enter password...</i>";
          check_color = "rgba(555555aa)";
          fail_color = "rgba(cc4444aa)";
          fail_text = "<i>Wrong password</i>";
          position = "0, -40";
          halign = "center";
          valign = "center";
        }
      ];

      label = [
        # Time
        {
          monitor = "";
          text = "$TIME";
          color = "rgba(e0e0e0ee)";
          font_size = 64;
          font_family = "Sans Bold";
          position = "0, 120";
          halign = "center";
          valign = "center";
        }
        # Date
        {
          monitor = "";
          text = "cmd[update:60000] LC_TIME=en_US.UTF-8 date +\"%A, %B %d, %Y\"";
          color = "rgba(a0a0a0cc)";
          font_size = 18;
          font_family = "Sans";
          position = "0, 55";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };
}
