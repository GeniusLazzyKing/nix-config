# lib/macosSystem.nix — darwinSystem + home-manager 接线
# 由 outputs/darwin/src/<host>.nix 调用;新增 mac 不需要改这里
{
  inputs,
  mylib,
  myvars,
}:

{
  system,
  darwin-modules, # 系统层模块:可复用聚合器(modules/darwin) + 主机目录(hosts/<host>)
  home-modules ? [ ], # 用户层装配入口(home/hosts/darwin/<host>.nix)
  username ? myvars.username, # 系统用户(HM 管理的对象)
}:

inputs.nix-darwin.lib.darwinSystem {
  inherit system;
  specialArgs = inputs // { inherit inputs mylib myvars; };
  modules = darwin-modules ++ [
    # nix-darwin 不做 Linux 那样的平台探测:nixpkgs 必须显式声明目标平台,
    # 否则会退化成求值机的架构(在 x86_64 Linux 上求值 mac 配置时会错位)
    { nixpkgs.hostPlatform = system; }

    # ── Home Manager 桥接 ──
    inputs.home-manager.darwinModules.home-manager
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = inputs // { inherit inputs mylib myvars; };
        # HM 接管已存在的配置文件时改名为 *.hm-backup 而不是报错
        backupFileExtension = "hm-backup";

        users.${username}.imports = home-modules;
      };
    }
  ];
}
