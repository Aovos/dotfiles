{ pkgs, ... }:

{
  programs.thunar = {
    enable = true;
    plugins = with pkgs; [
      thunar-archive-plugin
      thunar-volman
    ];
  };

  programs.xfconf.enable = true;

  environment.systemPackages = with pkgs; [
    xarchiver # Für Rechtsklick -> Entpacken / Komprimieren
    tumbler   # Für Bild- & Video-Thumbnails
  ];
}
