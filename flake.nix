{
  description = "Isaac NixOS config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Kernel
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    # nur-xddxdd = {
    #   url = "github:xddxdd/nur-packages";
    #   inputs.nixpkgs.follows = "nixpkgs";
    #   inputs.nix-cachyos-kernel.follows = "nix-cachyos-kernel";
    #   inputs.nix-index-database.follows = "nix-index-database";
    # };
    
    # Shells
    caelestia-cli = {
      url = "github:caelestia-dots/cli";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        caelestia-shell.follows = "";
      };
    };

    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        caelestia-cli.follows = "caelestia-cli";
      };
    };
    
    hyprland = {
      url = "github:hyprwm/Hyprland";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    kyuto = {
      url = "github:Theneillsaaco/kyuto";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ktabletop = {
      url = "git+https://invent.kde.org/theneillsaaco/ktabletop.git?ref=clean-up&dir=contrib/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    app-manager = {
      url = "github:kem-a/AppManager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mocktail = {
      url = "github:komaruworld/mocktail";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zinc = {
      url = "github:Mvkweb/zinc";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, lanzaboote, /* nur-xddxdd, */ ... }: 
  let
    system = "x86_64-linux";
    username = "isaac";
    myLib = import ./lib/importModules.nix { lib = nixpkgs.lib; };
    pkgs = nixpkgs.legacyPackages.${system};

    homeManagerBaseModule = { hostName, stateVersion, ... }: {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "backup";
        overwriteBackup = true;
        users.${username} = import ./home/isaac.nix;
        extraSpecialArgs = { 
          inherit inputs username myLib stateVersion hostName;
        };
      };
    };
    
    mkHost = { hostName, hostPath, stateVersion, arch ? system }:
      nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs username myLib stateVersion hostName;
        };
        modules = [
          hostPath
          lanzaboote.nixosModules.lanzaboote
          home-manager.nixosModules.home-manager
          homeManagerBaseModule
          {
            nixpkgs = {
              hostPlatform = arch;
              # { overlays = [ nur-xddxdd.overlays.default ]; }
            };

            system.stateVersion = stateVersion;
          }
        ];
      };
  in {
    # old laptop hp (Intel i5-7200U)
    nixosConfigurations.hp = mkHost {
      hostName = "hp";
      hostPath = ./hosts/laptop/hp/configuration.nix;

      # dont touch
      stateVersion = "25.11";
    };

    # lenovo new (Ryzen 7 5825U)
    nixosConfigurations.lenovo = mkHost {
      hostName = "lenovo";
      hostPath = ./hosts/laptop/lenovo/configuration.nix;

      # dont touch
      stateVersion = "26.05";
    };

    formatter.${system} = pkgs.alejandra;

    checks.${system} = {
      statix = pkgs.runCommand "statix-check" { nativeBuildInputs = [ pkgs.statix ]; } ''
        statix check ${./.}
        touch $out
      '';

      deadnix = pkgs.runCommand "deadnix-check" { nativeBuildInputs = [ pkgs.deadnix ]; } ''
        deadnix --fail ${./.} --exclude \
          ${./.}/hosts/laptop/hp/hardware-configuration.nix \
          ${./.}/hosts/laptop/lenovo/hardware-configuration.nix
        touch $out
      '';
    };

    devShells.${system} = {
      default = pkgs.mkShell {
        packages = with pkgs; [ statix deadnix alejandra ];
      };

      dotnet = pkgs.mkShell {
        packages = with pkgs; [ dotnet-sdk_11 ];
      };

      web = pkgs.mkShell {
        packages = with pkgs; [ nodejs bun ];
      };

      cpp = pkgs.mkShell {
        packages = with pkgs; [ gcc cmake ninja pkg-config ];
      };
    };
  };
}
