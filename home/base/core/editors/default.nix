# home/base/core/editors/default.nix — 编辑器配置聚合
{ mylib, ... }:

{
  imports = mylib.scanPaths ./.;
}
