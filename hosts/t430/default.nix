# hosts/t430/default.nix — t430 装配入口
# scanPaths ./ 自动加载本目录下所有 .nix：加一个关注点文件就自动生效。
# 本文件只保留「不属于任何关注点」的零散项。
{ mylib, myvars, ... }:

{
  imports = (mylib.scanPaths ./.) ++ [
    # 角色（niri 桌面会话）：可复用模块，不在本机目录里
    ../../modules/nixos/desktop.nix
  ];

  time.timeZone       = myvars.timeZone;
  system.stateVersion = myvars.stateVersion;
}
