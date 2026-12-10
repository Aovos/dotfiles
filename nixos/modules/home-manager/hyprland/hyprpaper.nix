{ ... }:

let
  wallpaper = "${./wallpapers/wallpaper_black.png}";
in
{
  services.hyprpaper = {
    enable = true;

    settings = {
      preload = [ wallpaper ];

      wallpaper = [
        {
          monitor = "";
          path = wallpaper;
          fit_mode = "cover";
        }
      ];

      splash = false;
    };
  };
}
