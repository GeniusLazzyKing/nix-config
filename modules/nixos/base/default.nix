# modules/nixos/base/default.nix — NixOS 系统基线：与机器无关、所有 NixOS 机器共享
{ mylib, ... }:

{
  imports = mylib.scanPaths ./. ++ [
    ../../base
  ];
}
