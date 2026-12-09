{ ... }:

{
  users.users."soto" = {
    isNormalUser = true;
    description = "soto";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  home-manager.users.soto = import ../../home.nix;
}
