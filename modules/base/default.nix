# modules/common/default.nix — 跨平台共用基线（NixOS 与 nix-darwin 都适用）
# 只放两边都有、且语义一致的系统项；平台专属的留在 modules/nixos 或 modules/darwin。
{ ... }:

{
  imports = [
    ./nix.nix
    ./packages.nix
    ./fonts.nix
  ];
}
