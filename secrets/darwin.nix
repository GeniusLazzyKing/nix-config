{
  pkgs,
  agenix,
  mysecrets,
  myvars,
  ...
}:
{
  imports = [
    agenix.darwinModules.default
  ];

  # enable logs for debugging
  launchd.daemons."activate-agenix".serviceConfig = {
    StandardErrorPath = "/Library/Logs/org.nixos.activate-agenix.stderr.log";
    StandardOutPath = "/Library/Logs/org.nixos.activate-agenix.stdout.log";
  };

  environment.systemPackages = [
    agenix.packages."${pkgs.stdenv.hostPlatform.system}".default
  ];

  # if you changed this key, you need to regenerate all encrypt files from the decrypt contents!
  age.identityPaths = [
    # Generate manually via `sudo ssh-keygen -A`
    "/etc/ssh/ssh_host_ed25519_key" # macOS, using the host key for decryption
  ];

  age.secrets =
    let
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
      # ---------------------------------------------
      # user can read this file.
      # ---------------------------------------------

      "deepseek-api-key" = {
        file = "${mysecrets}/desktop/deepseek-api-key.age";
        path = "/etc/agenix/deepseek-api-key";
      }
      // user_readable;

      # ---------------------------------------------
      # only root can read this file.
      # ---------------------------------------------
      # "wifi-password" = {
      #   file = "${mysecrets}/desktop/wifi-password.age";
      #   path = "/etc/agenix/wifi-password";
      # }
      // high_security;
    };

}
