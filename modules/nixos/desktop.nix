# modules/nixos/desktop.nix — 桌面角色：多台桌面机的共性配置
# （只放与机器无关的部分；机器特有配置留在 hosts/<host>/）
{ ... }:

{
  programs.niri.enable = true;
}
