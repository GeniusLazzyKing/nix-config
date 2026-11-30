# home/base/tui/default.nix — 用户层·终端工具:CLI / TUI 日常(三端通用)
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    eza
    fzf
    ripgrep
    btop
    fastfetch
    claude-code
  ];
}
