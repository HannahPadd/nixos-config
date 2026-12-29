{
  lib,
  osConfig,
  pkgs,
  ...
}:
let
  wallpaper = ./wallpapers/Xenia.png;
  uri = "file://${wallpaper}";
in
lib.mkIf osConfig.services.desktopManager.gnome.enable {

  home.packages = [ pkgs.rhythmbox ];

  dconf.enable = true;

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      accent-color = "purple";
      color-scheme = "prefer-dark";
      cursor-theme = "Adwaita";
      document-font-name = "Adwaita Sans 11";
      font-name = "Adwaita Sans 11";
      gtk-icon-theme = "Adwaita";
      gtk-theme = "Orchis-Dark";
      monospace-font-name = "Adwaita Mono 11";
      show-battery-percentage = true;
    };

    "org/gnome/desktop/background" = {
      color-shading-type = "solid";
      picture-uri = uri;
      picture-uri-dark = uri;
      picture-options = "zoom";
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
