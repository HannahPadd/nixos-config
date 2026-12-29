# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  ...
}:

{
  nix = {
    settings = {
      max-jobs = 8;
      cores = 12;
    };
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  boot = {
    plymouth = {
      enable = false;
      #theme = "bgrt";
      extraConfig = ''
        [Daemon]
        DeviceScale=2
      '';
    };

    # # Enable "Silent boot"
    # consoleLogLevel = 3;
    # kernelParams = [
    #   "quiet"
    #   "splash"
    #   "rd.udev.log_level=3"
    #   "rd.systemd.show_status=auto"
    # ];

    # Hide the OS choice for bootloaders.
    # It's still possible to open the bootloader list by pressing any key
    # It will just not appear on screen unless a key is pressed
    loader.timeout = 3;
    loader = {
      grub = {
        enable = false;
        device = "nodev"; # "nodev" is used for UEFI
        efiSupport = true;
        gfxmodeEfi = "1920x1080,auto";
        gfxpayloadEfi = "keep";
        extraConfig = ''
          insmod usb
          insmod usb_keyboard
          insmod ehci
          insmod ohci
          insmod uhci
          terminal_input usb_keyboard console
        '';
      };
      limine = {
        enable = true;
        efiSupport = true;
        maxGenerations = 10;
        resolution = "1920x1080";
      };
      efi.canTouchEfiVariables = true;
    };
  };

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  /*
      boot.kernelPatches = [
      {
        name = "amdgpu-ignore-ctx-privileges";
        patch = pkgs.fetchpatch {
          name = "cap_sys_nice_begone.patch";
          url = "https://github.com/Frogging-Family/community-patches/raw/master/linux61-tkg/cap_sys_nice_begone.mypatch";
          hash = "sha256-Y3a0+x2xvHsfLax/uwycdJf3xLxvVfkfDVqjkxNaYEo=";
        };
      }
    ];
  */

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Amsterdam";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "nl_NL.UTF-8";
    LC_IDENTIFICATION = "nl_NL.UTF-8";
    LC_MEASUREMENT = "nl_NL.UTF-8";
    LC_MONETARY = "nl_NL.UTF-8";
    LC_NAME = "nl_NL.UTF-8";
    LC_NUMERIC = "nl_NL.UTF-8";
    LC_PAPER = "nl_NL.UTF-8";
    LC_TELEPHONE = "nl_NL.UTF-8";
    LC_TIME = "nl_NL.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  services.udev.extraRules = ''
    ## SlimeVR
    # USB parent device
    SUBSYSTEM=="usb", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="7690", MODE="0666", TAG+="uaccess"

    # HID interface
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="7690", MODE="0666", TAG+="uaccess"

    # Serial interface (this applies directly to /dev/ttyACM0)
    SUBSYSTEM=="tty", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="7690", MODE="0666", TAG+="uaccess", ENV{ID_MM_DEVICE_IGNORE}="1"
  '';

  # I hate this, why won't nrf debugging just work :(
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    e2fsprogs
    libkrb5
    gmp
    gnutls
    libidn
    libidn2
    ncurses
    ncurses5
    libxcrypt-legacy
    zlib
    glibc
  ];

  programs.firefox.enable = true;
  programs.zsh.enable = true;

  programs.partition-manager.enable = true;

  programs.virt-manager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true; # Enables TPM emulator
    };
  };

  virtualisation.docker.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.segger-jlink.acceptLicense = true;
  nixpkgs.config.permittedInsecurePackages = [
    "docker-28.5.2"
    "segger-jlink-qt4-970"
  ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [

    ntfs3g
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  programs.steam = {
    enable = true; # Master switch, already covered in installation
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports for Source Dedicated Server hosting
    # Other general flags if available can be set here.
  };

  programs.gamescope = {
    enable = true;
    capSysNice = false;
  };

  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  services.flatpak.enable = true;

  services.wivrn = {
    enable = true;
    openFirewall = true;

    autoStart = false;

    package = (pkgs.wivrn.override { cudaSupport = true; });
  };

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [
    57621
    21110
    35903
    6969
    8266
    8080
  ];
  networking.firewall.allowedUDPPorts = [
    2021
    5353
    6969
    8080
    8266
    35903
    51820
  ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  networking.wireguard.enable = true;

  /*
    networking.wg-quick.interfaces = {
      wg0 = {
        configFile = "/home/hannah/nixos-config/WireGuard-VPN-Hannah.conf";
      };
    };
  */
}
