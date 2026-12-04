{
  lib,
  config,
  pkgs,
  agenix,
  mysecrets,
  myvars,
  ...
}:
with lib;
let
  cfg = config.modules.secrets;

  high_security = {
    mode = "0500";
    owner = "root";
  };
  user_readable = {
    mode = "0500";
    owner = myvars.username;
  };
in
{
  imports = [
    agenix.nixosModules.default
  ];

  options.modules.secrets = {
    desktop.enable = mkEnableOption "NixOS Secrets for Desktops";

    preservation.enable = mkEnableOption "whether use preservation and ephemeral root file system";
  };

  config = mkIf cfg.desktop.enable {
    environment.systemPackages = [
      agenix.packages."${pkgs.stdenv.hostPlatform.system}".default
    ];

    # if you changed this key, you need to regenerate all encrypt files from the decrypt contents!
    age.identityPaths =
      if cfg.preservation.enable then
        [
          # To decrypt secrets on boot, this key should exists when the system is booting,
          # so we should use the real key file path(prefixed by `/persistent/`) here, instead of the path mounted by preservation.
          "/persistent/etc/ssh/ssh_host_ed25519_key" # Linux
        ]
      else
        [
          "/etc/ssh/ssh_host_ed25519_key"
        ];

    age.secrets = {
      # DeepSeek API key (readable by the user, e.g. opencode reads it via $DEEPSEEK_API_KEY)
      "deepseek-api-key" = {
        file = "${mysecrets}/desktop/deepseek-api-key.age";
      }
      // user_readable;

      # ---------------------------------------------
      # only root can read this file.
      # ---------------------------------------------
      # "wifi-password" = {
      #   file = "${mysecrets}/desktop/wifi-password.age";
      # }
      // high_security;
    };
  };
}
