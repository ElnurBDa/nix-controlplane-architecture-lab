{ ... }:
{
  imports = [ ./hardware.nix ];
  boot.loader.grub.device = "/dev/sda";
  networking.hostName = "controller";
}
