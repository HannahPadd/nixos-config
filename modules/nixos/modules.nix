{ pkgs, lib, ... }: {

  imports = [
    ./common.nix
    ./gnome.nix
    ./plasma.nix
    ./users/hannah.nix
  ];

}
