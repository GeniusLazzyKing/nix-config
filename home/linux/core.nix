# home/linux/core.nix — Linux 无桌面用户装配入口(服务器 / 最小机)
{
  imports = [
    ../base/home.nix
    ../base/core
    ../base/tui
  ];
}
