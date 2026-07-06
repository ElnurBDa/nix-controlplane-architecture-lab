# infra

NixOS fleet: `controller` builds and deploys `prod` + `dev`.

| host       | IP              | role                         |
|------------|-----------------|------------------------------|
| controller | 192.168.110.132 | build/deploy host, this repo |
| prod       | 192.168.110.133 | app (2G / 200% CPU)          |
| dev        | 192.168.110.11  | app (512M / 50% CPU)         |

IPs live in `inventory.nix` — the single source for static addressing and `/etc/hosts`.

## Layout
- `inventory.nix` — host → IP
- `modules/common.nix` — shared policy (ssh, users, keys, nix settings)
- `modules/net.nix` — static IP (from hostname) + `/etc/hosts`
- `modules/app.nix` — the `myapp` service; prod/dev differ by cgroup limits
- `modules/app-host.nix` — app hardware + disko layout
- `hosts/<name>/` — per-host config

## Apply to controller (local)
    sudo nixos-rebuild switch --flake ~/infra#controller

## Deploy an app host (ongoing — build on controller, push closure)
    nixos-rebuild switch --flake ~/infra#prod --target-host root@prod --build-host localhost
    nixos-rebuild switch --flake ~/infra#dev  --target-host root@dev  --build-host localhost

Swap `switch` for `test` (no bootloader entry) or `boot` (next-boot only).

## Initial provision (bare NixOS installer ISO on target)

Set target's root authorized_keys to the controller deploy key first, then:

Target has internet (DHCP):
    nix run github:nix-community/nixos-anywhere -- --flake ~/infra#prod root@<dhcp-ip>

Target air-gapped / static-only (skip kexec so hand-set IP survives; closure built
on controller and copied to /mnt, so no target egress or RAM pressure):
    # on target ISO: sudo ip addr add <ip>/24 dev ens33
    nix run github:nix-community/nixos-anywhere -- \
      --flake ~/infra#dev --phases disko,install,reboot root@<ip>

## Maintenance
    nix flake update                                 # bump all inputs
    nix flake lock --update-input nixpkgs            # bump one
    sudo nixos-rebuild switch --rollback             # roll back controller
    nixos-rebuild switch --flake ~/infra#prod --target-host root@prod --rollback

## Check app
    ssh prod systemctl status myapp
    curl prod:8080
