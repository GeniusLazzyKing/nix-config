# modules/nixos/base/user-group.nix — NixOS 用户与组（对齐参考仓库同名文件）
{ myvars, ... }:

{
  users.users.${myvars.username} = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager" # 桌面联网用
      "wheel" # sudo
    ];
  };
}
