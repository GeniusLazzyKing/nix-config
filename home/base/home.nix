# home/base/home.nix — 「我是谁」:用户身份(三端通用,全 flake 唯一声明处)
# homeDirectory 不写:NixOS 模块下默认 /home/<username>;
# 未来 macOS 独立部署时(/Users/<username>)在 home/hosts/darwin/ 入口里设
{ myvars, ... }:

{
  home = {
    inherit (myvars) username stateVersion;
  };
}
