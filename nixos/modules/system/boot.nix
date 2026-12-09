{ ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Bootvorgang beschleunigen (wartet nicht auf Netzwerk)
  systemd.services.NetworkManager-wait-online.enable = false;
}
