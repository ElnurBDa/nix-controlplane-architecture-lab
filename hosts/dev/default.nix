{ ... }:
{
  imports = [ ../../modules/app-host.nix ];
  networking.hostName = "dev";
  myapp.env = "dev";
}
