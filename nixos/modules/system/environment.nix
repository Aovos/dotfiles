{ pkgs, ... }:

{
  environment.variables = {
    NIXOS_OZONE_WL = "1";
    GTK_THEME = "Colloid-Dark";
    EDITOR = "alacritty -e micro";
    VISUAL = "alacritty -e micro";
    SUDO_EDITOR = "micro";
  };

  environment.sessionVariables = {
    DOTNET_ROOT = "${pkgs.dotnetCorePackages.sdk_10_0}/share/dotnet";
  };

  environment.etc."xdg/user-dirs.defaults".text = ''
    [Settings]
    DESKTOP=Desktop
    DOWNLOAD=Downloads
    DOCUMENTS=Documents
    MUSIC=Music
    PICTURES=Pictures
    VIDEOS=Videos
  '';

  # Kompatibilität für nicht-gepatchte Binaries & AppImages
  programs.nix-ld.enable = true;
  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
