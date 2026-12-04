# home/linux/gui.nix — Linux 桌面用户装配入口(在 core 之上加图形层)
{
  imports = [
    ../base/home.nix
    ../base/core
    ../base/tui

    ./gui
    ../base/gui
  ];
}
