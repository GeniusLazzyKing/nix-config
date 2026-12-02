# modules/base/default.nix —— 跨平台共用基线（NixOS 与 nix-darwin 都适用）
# 对齐 ryan4yin/nix-config：每个子目录一个 default.nix，base 只做聚合。
{ mylib, ... }:

{
  imports = [
    ./nix
    ./packages
    ./fonts
  ];

  nixpkgs.config.allowUnfree = true;
}
