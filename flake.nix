{
  description = "My NixOS-WSL Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      # If using a stable channel you can use `url = "github:nix-community/nixvim/nixos-<version>"`
    };
  };

  outputs = { self, nixpkgs, nixos-wsl, home-manager, nixvim, ... }: {
    nixosConfigurations.wsl = nixpkgs.lib.nixosSystem {
      modules = [
        nixos-wsl.nixosModules.default
        ./hosts/wsl/configuration.nix
      	home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.nixos = import ./home-manager/wsl/home.nix;
        }
      ];
    };
    
    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      modules = [
          ./hosts/desktop/configuration.nix
          ./hosts/desktop/hardware-configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.nixos = import ./home-manager/desktop/home.nix;
          }
      ];
    };
    
    nixosConfigurations.server = nixpkgs.lib.nixosSystem {
      modules = [
          ./hosts/server/configuration.nix
          ./hosts/server/hardware-configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.root = import ./home-manager/server/home.nix;
          } 
      ];
    };

  };
}
