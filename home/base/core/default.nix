# home/base/core/default.nix — 用户层·三端最小环境:Linux 桌面 / macOS / 服务器都要
{ pkgs, ... }:

{
  imports = [ ./fish ./git.nix ./kitty ];

  # 会话环境变量
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # git/fish/wget 已由系统层（modules/base/packages.nix）提供；这里只留用户层专属包
  home.packages = with pkgs; [
    starship
  ];
}
