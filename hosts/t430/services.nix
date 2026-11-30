# modules/services.nix — 系统级后台服务

{ ... }:

{
  services.flatpak.enable  = true;  # 开/关 Flatpak
  services.openssh.enable  = true;  # 开/关 SSH 远程登录服务
  services.printing.enable = true;  # 开/关 打印服务（CUPS）
}
