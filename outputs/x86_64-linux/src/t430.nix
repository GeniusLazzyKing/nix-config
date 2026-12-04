# outputs/x86_64-linux/src/t430.nix — t430 主机构建定义
{ mylib, ... }:

{
  nixosConfigurations.t430 = mylib.nixosSystem {
    system = "x86_64-linux";

    # 系统层:可复用模块 + 主机目录（对齐 ryan4yin: 主机显式列出角色模块）
    nixos-modules = [
      ../../../modules/nixos/base
      ../../../modules/nixos/desktop.nix
      ../../../modules/nixos/power.nix
      ../../../modules/nixos/secrets.nix
      ../../../hosts/t430
    ];

    # 用户层装配入口(桌面走 gui,服务器走 core)
    home-modules = [ ../../../home/hosts/linux/t430.nix ];
  };
}
