{ ... }:
{
  imports = [ ./controller-hw.nix ];
  boot.loader.grub.device = "/dev/sda";
  networking = {
    hostName = "controller";
    useDHCP = false;
    interfaces.ens33.ipv4.addresses = [{ address = "192.168.110.132"; prefixLength = 24; }];
    defaultGateway = "192.168.110.2";
    nameservers = [ "192.168.110.2" ];
  };
}
