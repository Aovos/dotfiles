{ ... }:

{
  imports = [
    ./default-apps/default-apps.nix
    ./editors/micro.nix
    ./launcher/rofi.nix
    ./notifications/dunst.nix
    ./scripts
    ./shell/bash.nix
    ./terminal/alacritty.nix
    ./theming/theming.nix
  ];
}
