{
  description = "zzy's nix configuration for NixOS & macOS";

  # 输出组装全部下沉到 outputs/;flake.nix 本身只声明依赖
  outputs = inputs: import ./outputs inputs;

  # inputs 是 flake 的依赖;每一项会被拉取构建后作为参数传给 outputs 函数
  inputs = {
    # AI coding agents (opencode)
    llm-agents = {
      url = "github:numtide/llm-agents.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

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

    # macOS 机器:nix-darwin 提供 darwinSystem 与 macOS 系统栈
    # 复用本 flake 的 nixpkgs,避免 Linux / macOS 两套 nixpkgs 分裂
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # 密钥管理(secrets/ 目录只放密文)
    agenix = {
      url = "github:ryantm/agenix/0.18.0";
      # replaced with a type-safe reimplementation to get a better error message and less bugs.
      # url = "github:ryan4yin/ragenix";
      inputs.nixpkgs.follows = "nixpkgs";
      # Reuse the flake's own nix-darwin / home-manager instead of agenix's
      # pinned copies, collapsing duplicate lock nodes.
      inputs.darwin.follows = "nix-darwin";
      inputs.home-manager.follows = "home-manager";
    };

    # 私有密钥源:仓库里只有 age 密文,由 agenix 在 activation 时解密。
    # 明文永不进 git/nix/store;ssh 访问走本机 github.com 的 IdentityFile。
    mysecrets = {
      url = "git+ssh://git@github.com/GeniusLazzyKing/nix-secrets.git?ref=main&shallow=1";
      flake = false;
    };

    # agent skills (flake inputs, flake = false)
    mattpocock-skills = {
      url = "github:ryan4yin/mattpocock-skills";
      flake = false;
    };
    i-have-adhd = {
      url = "github:ryan4yin/i-have-adhd";
      flake = false;
    };
    humanizer = {
      url = "github:blader/humanizer/v3.1.0";
      flake = false;
    };
    ponytail = {
      url = "github:DietrichGebert/ponytail/v5.3.3";
      flake = false;
    };
    ########################  模板:未来按需解锁的输入  ########################
    #
    # # stable 源:unstable 上某个包坏掉时,从这里定点取包
    # nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    #
    # # 声明式分区(给新机器装机用)
    # disko = {
    #   url = "github:nix-community/disko";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };
}
