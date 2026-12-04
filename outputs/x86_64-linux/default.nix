# outputs/x86_64-linux/default.nix — 本架构的全部 flake 输出
# src/ 一机一文件,自动加载并合并;新增机器只在 src/ 加一个文件,无需改这里
{
  inputs,
  mylib,
  myvars,
}:

let
  inherit (inputs.nixpkgs) lib;
  args = { inherit inputs mylib myvars; };
  srcFiles = lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name) (
    builtins.readDir ./src
  );
in
lib.mergeAttrsList (lib.mapAttrsToList (name: _: import (./src + "/${name}") args) srcFiles)
