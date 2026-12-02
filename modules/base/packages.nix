# modules/common/packages.nix — 系统兜底包与 unfree 策略（NixOS 与 darwin 共用）
# 日常用户工具在用户层（home/base/），由 home-manager 管理；这里只留救援/root 用的最小集。
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    wget
  ];

  # macOS 上不少包是 unfree 或有 license 限制（如 claude-code、部分驱动工具）
  nixpkgs.config.allowUnfree = true;
}
