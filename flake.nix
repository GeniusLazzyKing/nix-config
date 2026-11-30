{
  description = "zzy's nix configuration for NixOS & macOS";

  # 输出组装全部下沉到 outputs/;flake.nix 本身只声明依赖
  outputs = inputs: import ./outputs inputs;

  # inputs 是 flake 的依赖;每一项会被拉取构建后作为参数传给 outputs 函数
  inputs = {
    # 官方 nixpkgs 源,默认跟踪 nixos-unstable
    # 手动定点到某个 commit:
    #   nix flake update nixpkgs --override-input nixpkgs github:NixOS/nixpkgs/<commit-hash>
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # home-manager:管理用户配置
    home-manager = {
      url = "github:nix-community/home-manager";

      # follows 表示继承:让 home-manager 复用本 flake 的 nixpkgs,
      # 避免两处 nixpkgs 版本分裂导致的问题
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia 桌面壳(niri 会话)
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ########################  模板:未来按需解锁的输入  ########################
    #
    # # stable 源:unstable 上某个包坏掉时,从这里定点取包
    # nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    #
    # # macOS 机器(配合 modules/darwin/ 与 outputs/ 的 darwin 架构)
    # nixpkgs-darwin.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    # nix-darwin = {
    #   url = "github:lnl7/nix-darwin";
    #   inputs.nixpkgs.follows = "nixpkgs-darwin";
    # };
    #
    # # 密钥管理(secrets/ 目录只放密文)
    # agenix = {
    #   url = "github:ryantm/agenix";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    #
    # # 声明式分区(给新机器装机用)
    # disko = {
    #   url = "github:nix-community/disko";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };
}
