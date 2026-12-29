{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./storage.nix
  ];

  networking.hostName = "desktop-hannah";
  system.stateVersion = "26.11";

  gnome.enable = true;
  plasma.enable = false;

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
