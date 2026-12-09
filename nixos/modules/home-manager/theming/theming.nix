{ config, pkgs, ... }:

{
  # GTK-Theme, Dark-Mode & Icons
  gtk = {
    enable = true;
    theme = {
      name = "Colloid-Dark";
      package = pkgs.colloid-gtk-theme.override {
        tweaks = [ "black" ];
        colorVariants = [ "dark" ];
      };
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
      gtk-cursor-theme-name = "McMojave-cursors";
      gtk-cursor-theme-size = 24;
    };
    gtk4 = {
      theme = config.gtk.theme;
      extraConfig = {
        gtk-application-prefer-dark-theme = 1;
      };
    };
  };

  # dconf-Einstellungen für GNOME/GTK-Apps
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Colloid-Dark";
      cursor-theme = "McMojave-cursors";
      icon-theme = "Papirus-Dark";
    };
  };

  # Qt-Anwendungen an GTK anpassen
  qt = {
    enable = true;
    platformTheme.name = "gtk";
    style.name = "gtk2";
  };
}
