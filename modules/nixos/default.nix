# modules/nixos/default.nix — 可复用 NixOS 模块聚合器（与机器无关，靠 imports 开关）
{ ... }:

{
  imports = [
    ./base   # 系统基线：所有 NixOS 机器共享
    # 角色 / 能力模块（如 ./desktop.nix）由需要的主机在 hosts/<host>/default.nix 显式 import
  ];
}
