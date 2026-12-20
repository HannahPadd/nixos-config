{ ... }:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "desktop-hannah";
  system.stateVersion = "26.11";

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.gamemode.enable = true;
}
