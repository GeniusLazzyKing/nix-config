# outputs/darwin/default.nix — 本平台的全部 flake 输出
# 目录名不带架构:mac 只有一台,真实架构写在 src/<host>.nix 的 system 里
# src/ 一机一文件,自动加载并合并;新增 mac 只在 src/ 加一个文件,无需改这里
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
