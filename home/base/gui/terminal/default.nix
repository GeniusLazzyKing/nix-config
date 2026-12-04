# home/base/gui/terminal/default.nix — 终端模拟器配置聚合
{ mylib, ... }:

{
  imports = mylib.scanPaths ./.;
}
