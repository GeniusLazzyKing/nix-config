# modules/nixos/base/fonts.nix — Linux 专属的 fontconfig 默认家族（macOS 走 CoreText，不需要）
{ ... }:

{
  fonts.fontconfig.defaultFonts = {
    monospace = [ "Maple Mono NF CN" "Noto Sans CJK SC" ];
    sansSerif = [ "Noto Sans CJK SC" ];
    serif = [ "Noto Serif CJK SC" ];
  };
}
