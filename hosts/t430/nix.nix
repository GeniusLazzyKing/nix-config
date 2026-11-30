# modules/nix.nix — Nix 自身：缓存、实验特性、垃圾回收
{
  pkgs,
  config,
  ...
}:
{
  nix.settings = {
    # 实验特性：flake 与 nix-command
    experimental-features = [ 
    "nix-command" 
    "flakes" 
    ];

    # 二进制缓存。priority 数字越小越先尝试，官方默认 40。
    # 前两项是官方缓存的镜像，数据与签名同源，无需额外 trusted-public-keys。
    # 末项显式保留官方源：镜像未命中时兜底，也防客户端配置漏掉默认源。
    substituters = [
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store?priority=10"
      "https://mirrors.ustc.edu.cn/nix-channels/store?priority=20"
      "https://cache.nixos.org/"
    ];
  };
}
