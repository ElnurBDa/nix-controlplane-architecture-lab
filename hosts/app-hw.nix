{ ... }:
{
  boot.loader.grub.device = "/dev/sda";
  boot.initrd.availableKernelModules = [ "ata_piix" "mptspi" "vmw_pvscsi" "sd_mod" "sr_mod" ];
}
