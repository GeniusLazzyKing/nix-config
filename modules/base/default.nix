# modules/base/default.nix —— 跨平台共用基线（NixOS 与 nix-darwin 都适用）
# 对齐 ryan4yin/nix-config：本目录下新增一个 .nix 就自动生效。
{ mylib, ... }:

{
  imports = mylib.scanPaths ./.;

  nixpkgs.config.allowUnfree = true;
}
