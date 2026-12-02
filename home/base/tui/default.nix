# home/base/tui/default.nix — 用户层·终端工具:CLI / TUI 日常(三端通用)
# neovim/eza/fzf/ripgrep/fastfetch 已上移到 modules/base/packages.nix；这里留 TUI 专属
{ pkgs, ... }:

{
  imports = [ ./agents ];

  home.packages = with pkgs; [
    btop
    claude-code
  ];
}
