# hosts/t430/default.nix — t430 装配入口
# scanPaths ./ 自动加载本目录下所有 .nix：加一个关注点文件就自动生效。
{ mylib, myvars, ... }:

{
  imports = mylib.scanPaths ./.;

  networking.hostName = "t430";

  time.timeZone       = myvars.timeZone;
  system.stateVersion = myvars.stateVersion;
}
