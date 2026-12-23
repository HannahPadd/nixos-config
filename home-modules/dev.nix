{
  config,
  lib,
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    #segger-jlink
    #nrf-command-line-tools
    gh
    dotnetCorePackages.sdk_9_0_1xx-bin
    opencode
    httpie
    httpie-desktop
  ];

  programs.git = {
    enable = true;
    settings.user.name = "HannahPadd";
    settings.user.email = "hannah@lindrob.nl";
    settings.init.defaultBranch = "main";
  };
}