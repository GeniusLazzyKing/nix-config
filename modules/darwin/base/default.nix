# modules/darwin/base/default.nix — macOS 系统基线：与机器无关、所有 mac 共享
# （nix 设置/GC/字体/兜底包在 modules/common；hostname/系统偏好等机器相关项留在 hosts/<host>/）
{ ... }:

{
  imports = [
    ../../base
    ./system.nix
  ];
}
