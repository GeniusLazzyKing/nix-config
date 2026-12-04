# outputs/default.nix — flake 输出组装层
# 组织方式对齐 ryan4yin/nix-config：outputs/<arch>/ 负责本架构，这里只汇总。
inputs:

let
  inherit (inputs.nixpkgs) lib;
  mylib  = import ../lib { inherit inputs; };
  myvars = import ../vars;

  # 本 flake 覆盖的架构（新增架构加一行；genAttrs 惰性求值，未访问的零开销）
  systems = [
    "x86_64-linux"
    "aarch64-linux"
    "aarch64-darwin"
    "x86_64-darwin"
  ];
  forAllSystems = lib.genAttrs systems;

  args = { inherit inputs mylib myvars; };

  nixosSystems = {
    x86_64-linux = import ./x86_64-linux args;
    # aarch64-linux = import ./aarch64-linux args;   # 该架构的机器出现时建目录并解开
  };
  nixosSystemValues = builtins.attrValues nixosSystems;

  # mac(nix-darwin):对齐参考仓库，目录名就是架构名
  darwinSystems = {
    aarch64-darwin = import ./aarch64-darwin args;
  };
  darwinSystemValues = builtins.attrValues darwinSystems;
in
{
  nixosConfigurations = lib.attrsets.mergeAttrsList (
    map (it: it.nixosConfigurations or { }) nixosSystemValues
  );

  darwinConfigurations = lib.attrsets.mergeAttrsList (
    map (it: it.darwinConfigurations or { }) darwinSystemValues
  );

  # 格式化工具：`nix fmt` 用它，与 modules/base/packages.nix 里的 nixfmt 同源
  formatter = forAllSystems (system: inputs.nixpkgs.legacyPackages.${system}.nixfmt);

  # 开发 shell：just / nushell / nixfmt（Justfile 里 `just shell` 进这里）
  devShells = forAllSystems (
    system:
    let
      pkgs = inputs.nixpkgs.legacyPackages.${system};
    in
    {
      default = pkgs.mkShell {
        packages = [
          pkgs.just
          pkgs.nushell
          pkgs.nixfmt
        ];
      };
    }
  );

  lib = mylib;
}
