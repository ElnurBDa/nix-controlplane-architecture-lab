{ config, lib, pkgs, ... }:
let
  cfg = config.myapp;
  limits = { prod = { mem = "2G"; cpu = "200%"; }; dev = { mem = "512M"; cpu = "50%"; }; }.${cfg.env};
in {
  options.myapp.env = lib.mkOption { type = lib.types.enum [ "prod" "dev" ]; };

  config = {
    systemd.services.myapp = {
      description = "myapp (${cfg.env})";
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.python3}/bin/python3 -m http.server 8080";
        MemoryMax = limits.mem;
        CPUQuota = limits.cpu;
        DynamicUser = true;
      };
    };
    networking.firewall.allowedTCPPorts = [ 8080 ];
  };
}
