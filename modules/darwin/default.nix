# modules/darwin/default.nix — 可复用 nix-darwin 模块聚合器（与机器无关）
{ mylib, ... }:

{
  imports = (mylib.scanPaths ./.) ++ [
    ../base
  ];
}
