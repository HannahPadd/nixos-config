{ desktopEnvironment, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = "framework-hannah";
  system.stateVersion = "25.11";

  gnome.enable = true;
  plasma.enable = false;

  home-manager.users.hannah.imports = [
    ../../modules/home-manager/users/hannah.nix
    ./home.nix
  ];

  services.hardware.bolt.enable = true;
}
