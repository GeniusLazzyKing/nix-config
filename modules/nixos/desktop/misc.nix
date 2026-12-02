# modules/nixos/desktop/misc.nix — 桌面系统的杂项服务
{ ... }:

{
  services.flatpak.enable = true;
  services.printing.enable = true;
}
