# modules/nixos/power.nix — 电源管理（笔记本/带电池的桌面机）
{ ... }:

{
  powerManagement.enable = true;

  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
    HandleLidSwitch = "suspend";
  };

  # 电池 widget / Control Center 读 UPower
  services.upower.enable = true;

  # 性能档位按钮调 powerprofilesctl
  services.power-profiles-daemon.enable = true;
}
