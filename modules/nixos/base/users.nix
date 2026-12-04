# modules/nixos/base/users.nix — 系统普通用户
{ myvars, ... }:

{
  users.users.${myvars.username} = {
    isNormalUser = true;
    description = myvars.username;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = [ ];
  };
}
