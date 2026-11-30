# modules/users.nix — 系统用户

{ ... }:

{
  users.users.zzy = {                              # 用户 zzy 的设置（改 zzy 换用户名）
    isNormalUser = true;                           # 开/关 普通用户（非系统账号）
    description  = "zzy";                          # 用户备注/显示名，改引号里改
    extraGroups  = [ "networkmanager" "wheel" ];   # 附加组，往数组里加组给权限（wheel=sudo）
    packages     = [ ];                            # 只给这用户装的软件，往数组里加
  };
}
