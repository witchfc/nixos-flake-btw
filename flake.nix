{
  description = "my super flake";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nvf.url = "github:notashelf/nvf";
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };
  outputs =
    {
      self,
      nvf,
      nixpkgs,
      home-manager,
      nur,
      ...
    }:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit home-manager;
        };
        modules = [
          ./configuration.nix
          ./hardware-configuration.nix
          nvf.nixosModules.default
          {
            nixpkgs.overlays = [ nur.overlays.default ];
          }
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.witch = import ./home.nix;
              backupFileExtension = "backup";
            };
          }
        ];
      };
    };
}
