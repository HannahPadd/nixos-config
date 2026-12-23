{ config, pkgs, inputs, ... }:
{
  imports = [
    ./home-modules/shell.nix
    ./home-modules/quickshell.nix
    ./home-modules/desktop.nix
    ./home-modules/dev.nix
    ./home-modules/games.nix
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
  home.file.".config/opencode/opencode.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    "model" = "ollama/gemma4:26b";
    "provider" = {
      "ollama" = {
        "npm" = "@ai-sdk/openai-compatible";
        "name" = "Remote Ollama Server";
        "options" = {
          "baseURL" = "http://192.168.1.162:11434/v1";
        };
        "models" = {
          "qwen3.6:27b" = { "name" = "Qwen 3.6 (27B)"; };
          "gemma4:31b" = { "name" = "Gemma 4 (31B)"; };
          "qwen3.6:latest" = { "name" = "Qwen 3.6 (Latest)"; };
          "qwen3.5:27b" = { "name" = "Qwen 3.5 (27B)"; };
          "gemma4:26b" = { "name" = "Gemma 4 (26B)"; };
          "moophlo/Qwen3-Coder-30B-A3B-Instruct-GGUF:latest" = { "name" = "Qwen3 Coder (GGUF)"; };
          "devstral:latest" = { "name" = "Devstral"; };
          "qwen2.5-coder:32b-instruct-q4_K_M" = { "name" = "Qwen 2.5 Coder (32B Q4)"; };
          "gemma3:27b-it-q8_0" = { "name" = "Gemma 3 (27B IT Q8)"; };
          "deepseek-r1:1.5b" = { "name" = "DeepSeek R1 (1.5B)"; };
          "qwen3.5:latest" = { "name" = "Qwen 3.5 (Latest)"; };
        };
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