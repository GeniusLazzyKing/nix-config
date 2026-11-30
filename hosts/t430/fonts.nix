# modules/fonts.nix — 字体安装与 fontconfig 默认家族

{ pkgs, ... }:

{
  fonts.packages = [                                        # 装哪些字体，往里加/删 pkgs. 字体
    pkgs.maple-mono.NF-CN-unhinted                          # Maple Mono 等宽中文编程字体
    pkgs.noto-fonts                                         # Noto 西文基础字体
    pkgs.noto-fonts-cjk-sans                                # 中文黑体（无衬线）
    pkgs.noto-fonts-cjk-serif                               # 中文宋体（衬线）
    pkgs.noto-fonts-color-emoji                             # 彩色 emoji
  ];

  fonts.fontconfig.defaultFonts = {                         # 系统默认字体，改这里换默认
    monospace = [ "Maple Mono NF CN" "Noto Sans CJK SC" ];  # 等宽默认，数组顺序就是回退顺序
    sansSerif = [ "Noto Sans CJK SC" ];                     # 无衬线默认
    serif     = [ "Noto Serif CJK SC" ];                    # 衬线默认
  };
}
