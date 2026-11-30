# modules/networking.nix — 主机名、网络后端、防火墙

{ ... }:

{
  networking.hostName              	= "t430";	# 主机名，改引号里改机器名
  networking.networkmanager.enable 	= true;		# 开/关 NetworkManager（管网络）
}
