# modules/darwin/default.nix — 可复用 nix-darwin 模块聚合器（与机器无关）
{ ... }:

{
  imports = [
    ./base   # 系统基线：所有 mac 共享
  ];
}
