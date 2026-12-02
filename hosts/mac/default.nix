# hosts/mac/default.nix — mac 装配入口
# scanPaths ./ 自动加载本目录下所有 .nix：加一个关注点文件就自动生效。
{ mylib, myvars, ... }:

{
  imports = mylib.scanPaths ./.;

  # nix-darwin 的 stateVersion 是整数版本号(不是 NixOS 的 "26.05" 字符串)
  system.stateVersion = myvars.darwinStateVersion;

  time.timeZone = myvars.timeZone;

  # 机器名（Bonjour / 终端提示符 / 共享里看到的名字）
  networking.computerName = "mac";
  networking.hostName = "mac";
  networking.localHostName = "mac";
}
