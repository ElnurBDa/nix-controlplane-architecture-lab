{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, disko, ... }:
  let
    mkHost = modules: nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [ ./common.nix ] ++ modules;
    };
  in {
    nixosConfigurations = {
      controller = mkHost [ ./hosts/controller.nix ];
      prod = mkHost [ disko.nixosModules.disko ./hosts/prod.nix ];
      dev  = mkHost [ disko.nixosModules.disko ./hosts/dev.nix ];
    };
  };
}
