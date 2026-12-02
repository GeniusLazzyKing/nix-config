# modules/nixos/base/networking/default.nix — 网络后端（主机名由 hosts/<host> 负责）
{ ... }:

{
  networking.networkmanager.enable = true;
}
