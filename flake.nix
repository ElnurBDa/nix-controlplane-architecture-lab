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
      modules = [ ./modules/common.nix ./modules/net.nix ] ++ modules;
    };
  in {
    nixosConfigurations = {
      controller = mkHost [ ./hosts/controller ];
      prod = mkHost [ disko.nixosModules.disko ./hosts/prod ];
      dev  = mkHost [ disko.nixosModules.disko ./hosts/dev ];
    };
  };
}
