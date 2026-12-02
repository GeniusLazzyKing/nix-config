# home/base/core/kitty/default.nix — kitty 终端配置:三端共用同一份
# 只管配置文件;包体由各平台的层提供(Linux 桌面在 home/linux/gui,macOS 在
# home/hosts/darwin/mac.nix),这样主题/键位到哪台机器都一样。
{ pkgs, lib, ... }:

let
  # GUI 方式启动(点 Dock / 访达)的 kitty 只继承 launchd 的最小 PATH,
  # 找不到 nix profile 里的 fish → 把 shell 写成 store 绝对路径。
  # 三台机器同一个 nixpkgs,路径一致。
  fishPath = lib.getExe pkgs.fish;
  baseConf = builtins.readFile ./kitty.conf;
in
{
  # 原先散在 ~/.config/kitty 手改。改这里的文件,switch 后生效;
  # 用 `kitty +kitten themes` 换主题的话,要把结果搬回 current-theme.conf。
  xdg.configFile = {
    "kitty/kitty.conf".text = builtins.replaceStrings [ "@shell@" ] [ fishPath ] baseConf;
    "kitty/current-theme.conf".source = ./current-theme.conf;
  };
}
