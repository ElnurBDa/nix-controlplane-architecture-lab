{ pkgs, ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  virtualisation.vmware.guest.enable = true;

  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "prohibit-password"; 
  };

  users.users.admin = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ7jaG6Qb2CBXwE4Qw2nGC+pZy2obos/oSfsFGPtwJzw elnurbda@gmail.com" ]; # from my laptop
  };
  # lets the controller push closures to root@ on every host:
  users.users.root.openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM1IyRZJDyaueuajQxZYBV2yf02rUf/QvUXaEeQjceO2 root@controller" ]; # generated in this controller host
  security.sudo.wheelNeedsPassword = false;

  zramSwap.enable = true;
  environment.systemPackages = with pkgs; [ git vim btop ];
  system.stateVersion = "25.11";
}
