{
  description = "A simple NixOS flake";

  inputs = {
    # NixOS official package source, using the nixos-25.11 branch here
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    home-manager = {
      url = "github:nix-community/home-manager/";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quickshell = {
      # add ?ref=<tag> to track a tag
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";

      # THIS IS IMPORTANT
      # Mismatched system dependencies will lead to crashes and other issues.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # kwin-effects-glass flake module
    kwin-effects-glass = {
      url = "github:4v3ngR/kwin-effects-glass";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-splash-plasma6 = {
      url = "github:nimrodium/nixos-splash-plasma6";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      plasma-manager,
      nixos-hardware,
      ...
    }:
    let
      mkSystem =
        {
          hostModules,
          homeModules ? [ ],
          desktopEnvironment ? "gnome",
        }:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs desktopEnvironment; };
          modules = [
            ./modules/common.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.users.hannah.imports = [ ./home.nix ] ++ homeModules;
            }
          ]
          ++ hostModules;
        };
    in
    {
      nixosConfigurations = {
        framework-hannah =
          let
            desktopEnvironment = "gnome";
          in
          mkSystem {
            inherit desktopEnvironment;
            hostModules = [
              nixos-hardware.nixosModules.framework-16-amd-ai-300-series
              ./hosts/framework/default.nix
            ];
            homeModules =
              if desktopEnvironment == "plasma" then
                [
                  plasma-manager.homeModules.plasma-manager
                  ./home-modules/plasma.nix
                ]
              else
                [ ./home-modules/gnome.nix ];
          };
        desktop-hannah = mkSystem {
          hostModules = [ ./hosts/desktop/default.nix ];
          homeModules = [ ./home-modules/gnome.nix ];
        };
      };

      homeConfigurations = {
        desktop-hannah = home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
          extraSpecialArgs = { inherit inputs; };
          modules = [
            ./home.nix
            ./home-modules/gnome.nix
          ];
        };
      };
    };
}
