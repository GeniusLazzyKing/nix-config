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

  # mac(nix-darwin):目录名不带架构,架构写在 outputs/darwin/src/<host>.nix 的 system 里
  darwinSystems = {
    darwin = import ./darwin args;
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

  formatter = forAllSystems (system: inputs.nixpkgs.legacyPackages.${system}.nixfmt);

  lib = mylib;
}
