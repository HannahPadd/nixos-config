{ pkgs, ... }:
{
  users.users.hannah = {
    isNormalUser = true;
    description = "Hannah Lynn Lindrob";
    extraGroups = [
      "networkmanager"
      "wheel"
      "audio"
      "dialout"
      "plugdev"
      "docker"
      "uucp"
    ];
    shell = pkgs.zsh;
  };

  users.groups.libvirtd.members = [ "hannah" ];
}
