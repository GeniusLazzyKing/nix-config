# neovim 配置：仓库为唯一真源，用 out-of-store 链接挂到 ~/.config/nvim。
# 好处是改 lua 立刻生效，不需要 nixos-rebuild；代价是 nvim 不该往配置目录写东西
# （插件数据在 ~/.local/share/nvim，属于状态层，不进 git）。
{ config, ... }:
{
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nix-config/home/base/core/editors/neovim";
}
