# modules/base/packages.nix — 系统兜底包（NixOS 与 nix-darwin 共用）
# 日常用户工具在用户层（home/base/），由 home-manager 管理；这里只留救援/root 用的最小集。
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    wget
  ];
}
