{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  options = {
    plasma.enable = lib.mkEnableOption "KDE Plasma desktop";
  };

  config = lib.mkIf config.plasma.enable {
    # GDM takes over when GNOME is also enabled
    services.displayManager.sddm.enable = !config.gnome.enable;
    services.desktopManager.plasma6.enable = true;

    environment.systemPackages = with pkgs; [
      inputs.nixos-splash-plasma6.packages.${pkgs.stdenv.hostPlatform.system}.default
      libsForQt5.qtstyleplugin-kvantum
      kdePackages.qtstyleplugin-kvantum
      kdePackages.krdc
      catppuccin-kvantum
    ];
  };
}
