{ desktopEnvironment, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "framework-hannah";
  system.stateVersion = "25.11";

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.hardware.bolt.enable = true;
}
