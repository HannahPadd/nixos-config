{
  config,
  lib,
  pkgs,
  ...
}:
{
  options = {
    gnome.enable = lib.mkEnableOption "Enable Gnome DE";
  };

  config = lib.mkIf config.gnome.enable {

    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    environment.systemPackages = with pkgs; [
      gnome-tweaks
      orchis-theme
      gnome-themes-extra
      gnomeExtensions.status-tray
    ];

    fonts.packages = [ pkgs.adwaita-fonts ];
  };
}
