# modules/boot.nix — 引导加载器与启动菜单

{ ... }:

{

  boot.loader.systemd-boot = {  		# systemd-boot启动菜单
    enable            = true;			# 开/关
    configurationLimit = 5;    			# 菜单保留的版本数量
  };

  boot.loader.efi.canTouchEfiVariables = true;  # 允许把启动项写进主板 UEFI
}
