{ lib, osConfig ? null, pkgs, ... }:
lib.mkIf (osConfig == null || (osConfig.services.desktopManager.gnome.enable or false)) {
  home.packages = with pkgs; [
    gnome-tweaks
    orchis-theme
    gnome-themes-extra
    gnomeExtensions.status-tray
    rhythmbox
  ];

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Orchis-Dark";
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
