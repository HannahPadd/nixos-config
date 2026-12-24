{ lib, osConfig ? null, pkgs, ... }:
lib.mkIf (osConfig == null || (osConfig.services.desktopManager.gnome.enable or false)) {
  home.packages = with pkgs; [
    adwaita-fonts
    gnome-tweaks
    gnome-themes-extra
    orchis-theme
    gnomeExtensions.dash-to-dock
    gnomeExtensions.status-tray
    rhythmbox
  ];

  dconf.settings = {
    "org/gnome/shell" = {
      enabled-extensions = [
        "dash-to-dock@micxgx.gmail.com"
        "status-tray@keithvassallo.com"
      ];
    };

    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      cursor-theme = "Adwaita";
      cursor-size = 24;
      font-name = "Adwaita Sans 11";
      gtk-theme = "Adwaita";
      icon-theme = "Adwaita";
      monospace-font-name = "Adwaita Mono 11";
      show-battery-percentage = true;
    };

    "org/gnome/desktop/wm/preferences" = {
      button-layout = "appmenu:minimize,maximize,close";
    };

    "org/gnome/mutter" = {
      dynamic-workspaces = true;
      edge-tiling = true;
      workspaces-only-on-primary = false;
    };

    "org/gnome/desktop/wm/keybindings" = {
      close = [ "<Alt>F4" ];
    };

    "org/gnome/settings-daemon/plugins/power" = {
      sleep-inactive-ac-type = "nothing";
    };

    "org/gnome/desktop/session" = {
      idle-delay = 900;
    };

    "org/gnome/desktop/screensaver" = {
      lock-enabled = true;
    };
  };
}
