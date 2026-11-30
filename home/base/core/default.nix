# home/base/core/default.nix — 用户层·三端最小环境:Linux 桌面 / macOS / 服务器都要
{ pkgs, ... }:

{
  imports = [ ./fish ./git.nix ./kitty ];

  # 会话环境变量
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # shell 与最小工具(git/wget 系统层另备一份兜底;这里保证用户层独立可用)
  home.packages = with pkgs; [
    git
    wget
    fish
    starship
  ];
}
