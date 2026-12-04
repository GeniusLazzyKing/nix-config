# lib/nixosSystem.nix — nixosSystem + home-manager 接线
# 由 outputs/<arch>/src/<host>.nix 调用;新增机器不需要改这里
{
  inputs,
  mylib,
  myvars,
}:

{
  system,
  nixos-modules, # 系统层模块:可复用聚合器(modules/nixos) + 主机目录(hosts/<host>)
  home-modules ? [ ], # 用户层装配入口(home/hosts/<platform>/<host>.nix)
  username ? myvars.username, # 系统用户(HM 管理的对象)
}:

inputs.nixpkgs.lib.nixosSystem {
  inherit system;
  specialArgs = inputs // { inherit inputs mylib myvars; };
  modules = nixos-modules ++ [
    # ── Home Manager 桥接 ──
    inputs.home-manager.nixosModules.default
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = inputs // { inherit inputs mylib myvars; };
        # HM 接管已存在的配置文件(如 ~/.config/fish/config.fish)时,
        # 自动把原文件改名为 *.hm-backup 而不是报错
        backupFileExtension = "hm-backup";

        users.${username}.imports = home-modules;
      };
    }
  ];
}
