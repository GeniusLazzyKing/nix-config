# modules/common/fonts.nix — 字体安装（NixOS 与 darwin 共用；darwin 走 fonts.packages 链到 ~/Library/Fonts）
{ pkgs, ... }:

{
  fonts.packages = [
    pkgs.maple-mono.NF-CN-unhinted # Maple Mono 等宽中文编程字体
    pkgs.noto-fonts                # Noto 西文基础字体
    pkgs.noto-fonts-cjk-sans       # 中文黑体（无衬线）
    pkgs.noto-fonts-cjk-serif      # 中文宋体（衬线）
    pkgs.noto-fonts-color-emoji    # 彩色 emoji
  ];
}
