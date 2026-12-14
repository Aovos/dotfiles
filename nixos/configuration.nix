{ ... }:

{
  ####################################################################
  # Imports
  ####################################################################
  imports = [
    /etc/nixos/state-version.nix
    /etc/nixos/hardware-configuration.nix

    ./modules/desktop
    ./modules/gaming
    ./modules/network
    ./modules/packages
    ./modules/system
    ./modules/user
    ./modules/virtualisation
  ];

}

