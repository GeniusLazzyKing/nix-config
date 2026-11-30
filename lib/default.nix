# lib/default.nix — ★ mylib 统一入口
# 组织方式对齐 ryan4yin/nix-config：跨模块共用的工具全部收在这一个 attrset，
# 经 specialArgs 的 `mylib` 传给每个 nixos / home / darwin 模块。
{ inputs }:

let
  lib = inputs.nixpkgs.lib;
  myvars = import ../vars;
  mylib = rec {
    inherit lib;

    # 一台 NixOS 机器 = nixosSystem(系统模块) + home-manager(用户模块)
    nixosSystem = import ./nixosSystem.nix { inherit inputs mylib myvars; };

    # 一台 mac = darwinSystem(系统模块) + home-manager(用户模块)
    macosSystem = import ./macosSystem.nix { inherit inputs mylib myvars; };

    # 相对仓库根取路径，避免满屏 ../../..
    relativeToRoot = lib.path.append ../.;

    # 把一个目录下所有 .nix（默认排除 default.nix）展开成 imports 列表。
    # 目录本身也算一项：交给 Nix 自动加载该目录的 default.nix。
    # 效果：hosts/<host>/ 里新加一个关注点文件就自动生效，不用改 default.nix。
    scanPaths =
      path:
      builtins.map (f: (path + "/${f}")) (
        builtins.attrNames (
          lib.attrsets.filterAttrs (
            name: type:
            (type == "directory")
            || ((name != "default.nix") && (lib.strings.hasSuffix ".nix" name))
          ) (builtins.readDir path)
        )
      );
  };
in
mylib
