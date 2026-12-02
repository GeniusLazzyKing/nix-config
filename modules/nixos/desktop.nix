# modules/nixos/desktop.nix — 桌面角色：多台桌面机的共性配置
{ ... }:

{
  imports = [ ./desktop ];

  programs.niri.enable = true;
}
