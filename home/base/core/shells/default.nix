# home/base/core/shells/default.nix — shell 配置聚合
{ mylib, ... }:

{
  imports = mylib.scanPaths ./.;
}
