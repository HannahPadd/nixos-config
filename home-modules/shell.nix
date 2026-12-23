{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.bash.enable = true;

  # starship - an customizable prompt for any shell
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zsh = {
    enable = true;
    autocd = true;
    dotDir = "${config.home.homeDirectory}/.config/zsh";
    enableCompletion = true;
    autosuggestion.enable = true;
    initContent = ''
      hyfetch
      '';

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "python"
        "man"
      ];
    };
    plugins = [
    ];
  };

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono 
    fastfetch
    nixfmt
    neovim
    tmux
    vim
    wget
    hyfetch
    zip
    xz
    unzip
    p7zip
    cowsay
    file
    which
    tree
    gnused
    gnutar
    gawk
    zstd
    gnupg
    nix-output-monitor
    glow
    btop  
    iotop 
    iftop
    strace
    ltrace
    lsof 
    sysstat
    lm_sensors 
    ethtool
    pciutils 
    usbutils 
    direnv
    screen
  ];
}