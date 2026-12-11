{ ... }:

{
  wayland.windowManager.hyprland.settings.windowrule = [
    # Alacritty
    {
      name = "float-alacritty";
      "match:class" = "Alacritty";
      "match:title" = "Alacritty";
      float = true;
      size = "600 400";
    }

    # Firefox Picture-in-Picture
    {
      name = "firefox-pip";
      "match:class" = "firefox";
      "match:title" = "Picture-in-Picture";
      float = true;
      pin = true;
    }

    # MPV
    {
      name = "float-mpv";
      "match:class" = "mpv";
      float = true;
    }

    # imv
    {
      name = "float-imv";
      "match:class" = "imv";
      float = true;
      center = true;
      size = "50% 50%";
    }

    # Evince
    {
      name = "evince";
      "match:class" = "org.gnome.Evince";
      float = true;
      center = true;
      size = "1500 850";
    }

    # Xournal++
    {
      name = "xournal++";
      "match:class" = "com.github.xournalpp.xournalpp";
      float = true;
      center = true;
      size = "1600 950";
    }

    # Blueman Manager
    {
      name = "blueman";
      "match:class" = ".blueman-manager-wrapped";
      float = true;
      center = true;
      size = "600 400";
    }

    # Pavucontrol
    {
      name = "pavucontrol-center";
      "match:class" = "org.pulseaudio.pavucontrol";
      float = true;
      center = true;
      size = "900 500";
    }

    # Songrec
    {
      name = "songrec-center";
      "match:class" = "re.fossplant.songrec";
      float = true;
      center = true;
      size = "1400 800";
    }

    # Tenacity
    {
      name = "tenacity-center";
      "match:class" = "tenacity";
      float = true;
      center = true;
      size = "1600 600";
    }

    # GParted
    {
      name = "gparted-center";
      "match:class" = "GParted";
      float = true;
      center = true;
      size = "900 600";
    }

    # Scrcpy
    {
      name = "Scrcpy";
      "match:class" = ".scrcpy-wrapped";
      float = true;
      center = true;
      size = "461 1000";
    }

    # LibreOffice
    {
      name = "libreoffice-center";
      "match:class" = "^(libreoffice-.*|Soffice)$";
      float = true;
      center = true;
      size = "900 1000";
    }
  ];
}
