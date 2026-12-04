# modules/nixos/base/security.nix — NixOS 安全基线（仅 Linux）
{ ... }:

{
  # wheel 组执行 sudo 仍需密码（不放开免密）
  security.sudo.wheelNeedsPassword = true;
}
