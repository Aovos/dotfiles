{ ... }:

{
  ####################################################################
  # Imports
  ####################################################################
  imports = [
    /etc/nixos/hardware-configuration.nix

    ./modules/desktop
    ./modules/gaming
    ./modules/network
    ./modules/packages
    ./modules/system
    ./modules/user
    ./modules/virtualisation
  ];

  ####################################################################
  # Systemversion
  ####################################################################
  system.stateVersion = "25.11";
}

