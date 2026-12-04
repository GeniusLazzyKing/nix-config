# outputs/darwin/src/mac.nix — mac 主机构建定义
{ mylib, ... }:

{
  darwinConfigurations.mac = mylib.macosSystem {
    # Apple Silicon 用 aarch64-darwin;Intel Mac 改成 x86_64-darwin
    system = "aarch64-darwin";

    # 系统层:可复用模块聚合器 + 主机目录
    darwin-modules = [
      ../../../modules/darwin
      ../../../secrets/darwin.nix
      ../../../hosts/mac
    ];

    # 用户层装配入口
    home-modules = [ ../../../home/hosts/darwin/mac.nix ];
  };
}
