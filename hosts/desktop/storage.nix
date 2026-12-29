{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:
{
  fileSystems."/mnt/Data" = {
    device = "/dev/disk/by-uuid/c85dee1f-b56c-47c0-83a8-4541d01ec24e";
    fsType = "ext4";
    options = [
      "nofail"
      "users"
    ];
  };

  fileSystems."/mnt/SATA SSD" = {
    device = "/dev/disk/by-uuid/2297bdc9-e42f-4f2b-be00-e4a14c6f8992";
    fsType = "ext4";
    options = [
      "nofail"
      "users"
    ];
  };
}
