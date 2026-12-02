# modules/nixos/base/default.nix — NixOS 系统基线：与机器无关、所有 NixOS 机器共享
# （nix.gc、通用服务策略……；locale 等机器相关项留在 hosts/<host>/）
{ ... }:

{
  imports = [
    ./overlays.nix
    ./fonts.nix
    ../../base
  ];
}
