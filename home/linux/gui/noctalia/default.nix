{ config, ... }:

{
  # Noctalia 配置按参考仓库（ryan4yin/nix-config）的三层方式管理：
  #   1. 仓库基线  config.toml        —— 本文件，out-of-store 符号链接
  #   2. 主机覆盖  host-<host>.toml   —— 需要时再加（目前单机，未建）
  #   3. 状态层    ~/.local/state/noctalia/settings.toml —— 设置界面写，优先级最高
  #
  # 为什么不用 programs.noctalia.settings：它会把配置链进 store，改一个字都要
  # home-manager switch；而 out-of-store 链接直接读仓库文件，编辑即热重载。
  # 另外 home-manager 这边的版本（2026-08-06）还没有 programs.noctalia 模块，
  # 包仍来自 flake input `noctalia`。
  #
  # Noctalia 从不改写 ~/.config/noctalia/ 下的文件，所以这个链接是安全的；
  # 设置界面里的改动会落到状态层，不会被覆盖。
  xdg.configFile."noctalia/config.toml".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nix-config/home/linux/gui/noctalia/config/config.toml";
}
