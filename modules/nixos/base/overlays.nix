# modules/nixos/base/overlays.nix — 包改写接线：overlays/ 只改包，不写配置
{ ... }:

{
  nixpkgs.overlays = [ (import ../../../overlays) ];
}
