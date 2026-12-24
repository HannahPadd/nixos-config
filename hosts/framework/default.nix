{ desktopEnvironment, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "framework-hannah";
  system.stateVersion = "25.11";

  services.displayManager.gdm.enable = desktopEnvironment == "gnome";
  services.displayManager.sddm.enable = desktopEnvironment == "plasma";
  services.desktopManager.gnome.enable = desktopEnvironment == "gnome";
  services.desktopManager.plasma6.enable = desktopEnvironment == "plasma";

  services.hardware.bolt.enable = true;
}
