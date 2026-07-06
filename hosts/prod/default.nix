{ ... }:
{
  imports = [ ../../modules/app-host.nix ];
  networking.hostName = "prod";
  myapp.env = "prod";
}
