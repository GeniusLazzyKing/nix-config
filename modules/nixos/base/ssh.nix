# modules/nixos/base/ssh.nix — 远程登录
{ ... }:

{
  services.openssh.enable = true;
}
