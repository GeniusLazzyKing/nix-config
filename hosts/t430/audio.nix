# modules/audio.nix — PipeWire 音频栈

{ ... }:

{
  security.rtkit.enable = true;                 # 开/关 实时调度权限（防音频卡顿）

  services.pipewire = {                        	# PipeWire 音频服务设置
    enable           	= true;                 # 开/关 PipeWire
    alsa.enable      	= true;                 # 开/关 ALSA 兼容（老程序出声）
    alsa.support32Bit 	= true;                 # 开/关 32 位程序支持（Wine/老游戏）
    pulse.enable     	= true;                 # 开/关 PulseAudio 兼容（只认 pulse 的程序）
  };
}
