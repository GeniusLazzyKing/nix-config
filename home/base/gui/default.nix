# home/base/gui/default.nix — 用户层·图形应用（三端通用）
{ mylib, ... }:

{
  imports = mylib.scanPaths ./.;
}
