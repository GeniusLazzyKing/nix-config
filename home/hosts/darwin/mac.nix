# home/hosts/darwin/mac.nix — mac 的用户层装配入口
# 桌面机：三端通用(base/home.nix 身份 + core 最小环境 + tui 终端工具)
# 这台机器专属的用户配置直接写在本文件
{ myvars, pkgs, ... }:

{
  imports = [
    ../../base/home.nix
    ../../base/core
    ../../base/tui
    ../../base/gui
    ../../darwin/proxy
  ];

  # home/base/home.nix 不写 homeDirectory(交给 NixOS 默认 /home/<username>);
  # macOS 必须在这里显式设成 /Users/<username>
  home.homeDirectory = "/Users/${myvars.username}";

  # kitty 的配置文件在 home/base/core/kitty(三端共用),包体按平台各层自带:
  # Linux 桌面在 home/linux/gui,macOS 在这里。
  home.packages = [ pkgs.kitty ];
}
