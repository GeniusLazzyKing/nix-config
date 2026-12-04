# modules/base/security.nix — 跨平台安全基线（对齐参考仓库同名文件）
# 参考仓库在此挂私有 PKI 的 CA 证书；我们暂无私有 CA，只保留 sudo 语义。
{ lib, pkgs, ... }:

{
  config = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    # wheel 组执行 sudo 仍需密码（不放开免密）
    security.sudo.wheelNeedsPassword = true;
  };
}
