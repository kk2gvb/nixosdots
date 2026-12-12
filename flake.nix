{
  description = "My first NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvim-cfg = {
      url = "github:kk2gvb/nvim-cfg/master";
      flake = false;
    }; 
    
    hypr-dotfiles = {
      url = "github:kk2gvb/hypr-dotfiles/main";
      flake = false;
    };
    # hydenix = {
    #   url = "github:richen604/hydenix";
    #   inputs.nixpkgs.follows = "nixpkgs-unstable";
    # };
    happ-nix.url = "github:d4hl/happ-nix";

  };

  outputs = { self, nixpkgs, nixpkgs-unstable, disko, home-manager, stylix, niri, noctalia, happ-nix, ... }@inputs:
  let
    system = "x86_64-linux";
    hostname = "nixos";

    pkgs-unstable = import nixpkgs-unstable {
      inherit system;
      config.allowUnfree = true;
    };

    user = import ./user.nix;

  in {
    nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {
        inherit inputs pkgs-unstable user;
      };

      modules = [
        # disko.nixosModules.disko
        {
            nixpkgs.overlays = [
            (final: prev: {
                amnezia-vpn-bin = final.callPackage ./packages/amnezia-vpn-bin.nix {};
            })
            ];
        }
        ./configuration.nix
        
        inputs.silentSDDM.nixosModules.default

        happ-nix.nixosModules.default
        {
            programs.happ.enable = true;
            programs.happ.tunMode.enable = true;
        }

	# stylix.homeModules.stylix

        home-manager.nixosModules.home-manager
        # niri.nixosModules.niri

        {
          home-manager = {
            useGlobalPkgs = true; # true;
            useUserPackages = true;
            extraSpecialArgs = { inherit pkgs-unstable inputs user; };
            users.${user.username} = {
              imports = [
                ./home/default.nix
              ];
            };
          };
        }
      ];
    };
  };
}
