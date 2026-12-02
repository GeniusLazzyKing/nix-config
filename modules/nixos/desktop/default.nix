# modules/nixos/desktop/default.nix — 桌面环境细节
{ mylib, ... }:

{
  imports = mylib.scanPaths ./.;
}
