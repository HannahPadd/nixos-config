{
  config,
  lib,
  pkgs,
  ...
}:

{  
    home.packages = with pkgs; [
    protonup-qt
    slimevr
    vintagestory
    moonlight-qt
    prismlauncher
    itgmania
    xonotic
    wayvr
    xrizer
    parsec-bin
  ];
}