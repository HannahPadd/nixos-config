{ ... }:

{
  imports = [
    ../shell.nix
    ../quickshell.nix
    ../desktop.nix
    ../dev.nix
    ../gnome.nix
    ../plasma.nix
  ];

  home.username = "hannah";
  home.homeDirectory = "/home/hannah";

  # Import files from the current configuration directory into the Nix store,
  # and create symbolic links pointing to those store files in the Home directory.

  # home.file.".config/i3/wallpaper.jpg".source = ./wallpaper.jpg;

  # Import the scripts directory into the Nix store,
  # and recursively generate symbolic links in the Home directory pointing to the files in the store.
  # home.file.".config/i3/scripts" = {
  #   source = ./scripts;
  #   recursive = true;   # link recursively
  #   executable = true;  # make all files executable
  # };

  # encode the file content in nix configuration file directly
  # home.file.".xxx".text = ''
  #     xxx
  # '';

  programs.alacritty = {
    enable = true;
    settings = {
      cursor = {
        style = "Underline";
        vi_mode_style = "None";
        unfocused_hollow = true;
        thickness = 0.15;
      };
      font.size = 12;
      font.normal = {
        family = "JetBrainsMono Nerd Font";
        style = "Regular";
      };
      font.bold = {
        family = "JetBrainsMono Nerd Font";
        style = "Bold";
      };
      font.italic = {
        family = "JetBrainsMono Nerd Font";
        style = "Italic";
      };
      font.bold_italic = {
        family = "JetBrainsMono Nerd Font";
        style = "Bold Italic";
      };
      general.live_config_reload = true;
      selection = {
        semantic_escape_chars = ",│`|:\"' ()[]{}<>\t";
        save_to_clipboard = true;
      };
      window.opacity = 1.0;
      window.blur = true;
      window.dimensions = {
        lines = 35;
        columns = 110;
      };
    };
  };

  # This value determines the home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update home Manager without changing this value. See
  # the home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.11";
}
