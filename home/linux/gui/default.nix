# home/linux/gui/default.nix — Linux 桌面图形应用
# (noctalia / fuzzel 是 Wayland 专属,niri 只有 Linux 有 —— 这层进不了 base)
{ pkgs, inputs, ... }:

{
  imports = [ ./niri ];

  home.packages = with pkgs; [
    kitty
    qutebrowser
    vesktop
    fuzzel
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # kitty 配置跟仓库走（原先散在 ~/.config/kitty 手改）：改 ./kitty/ 里的文件，
  # switch 后自动生效。主题用 `kitty +kitten themes` 改的话要把结果搬回这里。
  xdg.configFile = {
    "kitty/kitty.conf".source = ./kitty/kitty.conf;
    "kitty/current-theme.conf".source = ./kitty/current-theme.conf;
  };
}
