{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

let
  enableWayland =
    drv: bin:
    drv.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.makeWrapper ];
      postFixup = (old.postFixup or "") + ''
        wrapProgram $out/bin/${bin} \
          --add-flags "--enable-features=UseOzonePlatform,WaylandWindowDecorations,WaylandPerMonitorScaling" \
          --add-flags "--ozone-platform=wayland"
      '';
    });
in
{
  home.packages = with pkgs; [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    chromium
    librewolf
    thunderbird
    blender
    filezilla
    (enableWayland discord "discord")
    obsidian
    (enableWayland spotify "spotify")
    appimage-run
    intellij-idea
    vscode
    gimp
    lmstudio
    libreoffice
    winetricks
    wineWow64Packages.waylandFull
    wireguard-tools
    easyeffects
    protonmail-desktop
    # proton-vpn
  ];
}
