# home/base/core/kitty/default.nix — kitty 终端配置:三端共用同一份
# 只管配置文件;包体由各平台的层提供(Linux 桌面在 home/linux/gui,macOS 在
# home/hosts/darwin/mac.nix),这样主题/键位到哪台机器都一样。
{ ... }:

{
  # 原先散在 ~/.config/kitty 手改。改这里的文件,switch 后生效;
  # 用 `kitty +kitten themes` 换主题的话,要把结果搬回 current-theme.conf。
  xdg.configFile = {
    "kitty/kitty.conf".source = ./kitty.conf;
    "kitty/current-theme.conf".source = ./current-theme.conf;
  };
}
