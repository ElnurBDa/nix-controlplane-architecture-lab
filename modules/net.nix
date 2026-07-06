{ lib, config, ... }:
let
  inventory = import ../inventory.nix;
  self = config.networking.hostName;
in {
  networking = {
    useDHCP = false;
    defaultGateway = "192.168.110.2";
    nameservers = [ "192.168.110.2" ];
    hosts = lib.mapAttrs' (n: ip: lib.nameValuePair ip [ n ]) inventory;
    interfaces.ens33.ipv4.addresses =
      lib.mkIf (inventory ? ${self}) [{ address = inventory.${self}; prefixLength = 24; }];
  };
}
