{ config, pkgs, ... }:

{
  # 系统兜底：只为 root / 救援场景保留的最小工具
  # 日常用户工具在用户层（home/base/），由 home-manager 管理
  environment.systemPackages = with pkgs; [
    git
    wget
  ];

  nixpkgs.config.allowUnfree = true;
}
