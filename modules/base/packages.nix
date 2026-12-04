# modules/base/packages.nix — 系统兜底包（NixOS 与 nix-darwin 共用）
# 日常 CLI 统一放这里：两台机器一份清单，用户层不再重复声明。
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # core tools
    fish
    fastfetch
    neovim
    just
    git

    # text processing
    eza
    fzf
    fd
    ripgrep

    # networking tools
    curl
    wget # 原有兜底：下载/排错用

    # formatting：参考仓库 just fmt 直接调 nixfmt，这里装进系统 PATH
    nixfmt

    # agent workspace（终端多路复用风格的 agent 管理器，nixpkgs 已收录）
    herdr

    # secrets/Justfile 用 nushell 做 shell、helix 做编辑器（对齐参考仓库）
    nushell
    helix
  ];
}
