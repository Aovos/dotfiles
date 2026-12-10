{ ... }:

{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/markdown" = [ "micro-terminal.desktop" ];
      "text/plain" = [ "micro-terminal.desktop" ];
      "image/png" = [ "imv.desktop" ];
      "image/jpeg" = [ "imv.desktop" ];
      "image/webp" = [ "imv.desktop" ];
      "image/gif" = [ "imv.desktop" ];
      "image/bmp" = [ "imv.desktop" ];
      "image/svg+xml" = [ "imv.desktop" ];
    };
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "alacritty.desktop" ];
  };
}
