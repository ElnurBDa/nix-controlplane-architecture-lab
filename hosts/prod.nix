{ ... }:
{
  imports = [ ./app-hw.nix ./app-disko.nix ../modules/app.nix ];
  networking = {
    hostName = "prod";
    useDHCP = false;
    interfaces.ens33.ipv4.addresses = [{ address = "192.168.110.133"; prefixLength = 24; }];
    defaultGateway = "192.168.110.2";
    nameservers = [ "192.168.110.2" ];
  };
  myapp.env = "prod";
}
