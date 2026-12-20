{
  description = "nix-darwin configuration for salmon";

  inputs = {
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      home-manager,
      nix-darwin,
      nixpkgs,
    }:
    let
      computerName = "salmon";
      system = "aarch64-darwin";
    in
    {
      darwinConfigurations.${computerName} = nix-darwin.lib.darwinSystem {
        specialArgs = {
          inherit computerName self;
          hostPlatform = system;
        };

        modules = [
          ./darwin
          home-manager.darwinModules.home-manager
        ];
      };

      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;
    };
}
