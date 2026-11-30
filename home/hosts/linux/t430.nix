# home/hosts/linux/t430.nix — t430 的用户层装配入口
# 桌面机走 ../../linux/gui.nix;未来服务器建同目录文件走 ../../linux/core.nix
# 这台机器专属的用户配置(显示器布局、缩放、字号等)直接写在本文件
{
  imports = [
    ../../linux/gui.nix
  ];
}
