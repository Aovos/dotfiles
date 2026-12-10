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

    # 💻 Entwicklung, IDEs & globale Sprachserver
    csharp-ls
    docker-compose
    dotnet-sdk_10
    jdt-language-server
    jdk21
    jetbrains.idea
    marksman
    prettier
    vscode-langservers-extracted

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

    # 🧊 Hyprland & Desktop-Helfer
    grim
    libnotify
    rofimoji
    satty
    slurp

    # 📁 Dateimanagement
    file-roller
    nautilus
    nemo

    # 🎨 Themes & Styling
    gtk-layer-shell
    gtk3
    nwg-look

    # 🖼️ Grafik & Design
    gimp
    imv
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
