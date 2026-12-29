{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./storage.nix
  ];

  networking.hostName = "desktop-hannah";
  system.stateVersion = "26.11";

  gnome.enable = false;
  plasma.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  home-manager.users.hannah.imports = [
    ../../modules/home-manager/users/hannah.nix
    ./home.nix
  ];

  programs.gamemode.enable = true;

}
