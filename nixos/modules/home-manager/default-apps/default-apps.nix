{ ... }:

{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/markdown" = [ "micro-terminal.desktop" ];
      "text/plain" = [ "micro-terminal.desktop" ];
    };
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "alacritty.desktop" ];
  };
}
