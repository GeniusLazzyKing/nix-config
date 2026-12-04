# home/linux/gui/default.nix — Linux 桌面图形应用
# (noctalia / fuzzel 是 Wayland 专属,niri 只有 Linux 有 —— 这层进不了 base)
{
  pkgs,
  inputs,
  mylib,
  ...
}:

{
  imports = mylib.scanPaths ./.;

  home.packages = with pkgs; [
    kitty
    qutebrowser
    vesktop
    fuzzel
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
