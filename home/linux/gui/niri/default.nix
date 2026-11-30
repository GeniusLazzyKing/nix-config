# home/linux/gui/niri/default.nix — niri 会话配置
#
# 结构对齐 ryan4yin/nix-config:配置本体是 conf/ 下的一组纯 KDL 文件,
# config.kdl 用 include 把其余文件串起来;Nix 侧只负责软链。
#
# 为什么用 mkOutOfStoreSymlink 而不是普通 source:
# niri 解析 include 的相对路径时,基于的是「配置文件本体」所在目录。
# 普通 source 会把 config.kdl 拷进 /nix/store 再软链过去,include 就会
# 去 store 目录里找兄弟文件而失败;mkOutOfStoreSymlink 让
# ~/.config/niri/*.kdl 直接指向仓库里的活文件 —— include 正常,
# 且改配置即改即生效(niri 会热加载,不用 rebuild)。
# 代价:配置依赖仓库固定在 ~/nix-config,挪仓库要同步改这里。
{ config, ... }:

let
  mkSymlink = config.lib.file.mkOutOfStoreSymlink;
  confPath = "${config.home.homeDirectory}/nix-config/home/linux/gui/niri/conf";
in
{
  xdg.configFile = {
    "niri/config.kdl".source = mkSymlink "${confPath}/config.kdl";
    "niri/keybindings.kdl".source = mkSymlink "${confPath}/keybindings.kdl";
    "niri/windowrules.kdl".source = mkSymlink "${confPath}/windowrules.kdl";
    "niri/niri-hardware.kdl".source = mkSymlink "${confPath}/niri-hardware.kdl";
    "niri/spawn-at-startup.kdl".source = mkSymlink "${confPath}/spawn-at-startup.kdl";
  };

  # ===== ryan4yin 有而我没配的功能,留作参考 =====

  # X11 应用支持:niri 25.08+ 会在 X11 客户端连接时按需拉起
  # xwayland-satellite(创建 X11 socket、导出 $DISPLAY),只需装上包。
  # 我目前全是 Wayland 原生应用,没装。
  # home.packages = with pkgs; [ xwayland-satellite ];

  # polkit 认证 agent:ryan4yin 自建 systemd user service 跑 KDE 的
  # polkit-kde-agent-1(挂在 niri.service 下)。我没配;哪天需要图形化的
  # root 授权弹窗(分区工具、虚拟机管理之类)再开。

  # 多 compositor 切换:他写了 ~/.wayland-session 脚本给 greetd 调用
  # (先停旧 niri.service 再 niri-session),换 compositor 不用改 greetd
  # 配置。我只用 niri 一个,不需要。

  # QQ/微信的 X11 剪贴板同步:他用自写的 pyclipsync 桥
  # (QQ 画 Wayland 窗口却走 X11 CLIPBOARD,xwayland-satellite 只在
  # X11 窗口聚焦时桥接)。我不装这些应用,用不到。
}
