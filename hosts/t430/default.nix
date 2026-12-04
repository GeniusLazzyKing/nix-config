# hosts/t430/default.nix — t430 装配入口
# scanPaths ./ 自动加载本目录下所有 .nix：加一个关注点文件就自动生效。
{ mylib, myvars, ... }:

{
  imports = mylib.scanPaths ./.;

  networking.hostName = "t430";

  time.timeZone = myvars.timeZone;
  system.stateVersion = myvars.stateVersion;
}

# 原生 mihomo（TUN）。启用前先把订阅配置放到 ~/.config/mihomo/config.yaml
# （参考 modules/nixos/desktop/mihomo-generate.nu），然后取消注释：
# modules.networking.mihomo.enable = true;
# modules.networking.mihomo.resolvedIntegration = true;
