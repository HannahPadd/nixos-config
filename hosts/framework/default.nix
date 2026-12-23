{ ... }:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "framework-hannah";
  system.stateVersion = "25.11";

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
    services.hardware.bolt.enable = true;
}
