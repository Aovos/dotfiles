{ pkgs, ... }:

{
  programs.nano.enable = false;

  environment.systemPackages = with pkgs; [
    # 🌐 Internet & Kommunikation
    firefox
    signal-desktop
    teams-for-linux
    thunderbird

    # 🧾 Office, Produktivität & Wissen
    anki
    evince
    libreoffice
    pdfarranger
    super-productivity
    xournalpp

    # 💻 Entwicklung, IDEs & Sprachserver
    alacritty
    csharp-ls
    docker-compose
    dotnet-sdk_10
    jdt-language-server
    jdk21
    jetbrains.idea
    marksman
    micro
    neovim
    prettier
    vscode-langservers-extracted

    # Rofi-Fix: Micro in Alacritty für Markdown & Textdateien öffnen
    (pkgs.makeDesktopItem {
      name = "micro-terminal";
      desktopName = "Micro Text Editor";
      exec = "alacritty -e micro %F";
      icon = "micro";
      terminal = false;
      mimeTypes = [ "text/markdown" "text/plain" ];
      categories = [ "Utility" "TextEditor" ];
    })

    # 🛠️ Terminal, CLI & Systemhelfer
    brightnessctl
    btop
    curl
    dconf-editor
    font-manager
    git
    lazygit
    playerctl
    rofi-network-manager
    scrcpy
    wl-clipboard

    # 🧊 Hyprland & Desktop-UI
    cava
    dunst
    grim
    hypridle
    hyprlock
    hyprpaper
    libnotify
    rofi
    rofimoji
    satty
    slurp
    waybar

    # 📁 Dateimanagement
    file-roller
    nautilus
    nemo

    # 🎨 Themes & Styling
    (colloid-gtk-theme.override {
      tweaks = [ "black" ];
      colorVariants = [ "dark" ];
    })
    gtk-layer-shell
    gtk3
    nwg-look
    papirus-icon-theme

    # 🖼️ Grafik & Design
    feh
    gimp
    inkscape

    # 🎵 Audio & Medien
    mpv
    obs-studio
    pavucontrol
    shotcut
    songrec
    spotify
    tenacity
    vlc
  ];
}
