# home/base/tui/agents/opencode.nix — 在 activation 时把 agenix 里的 key 填进 opencode 配置
{ lib, ... }:
let
  configJson = ''
    {
      "$schema": "https://opencode.ai/config.json",
      "provider": {
        "deepseek": {
          "npm": "@ai-sdk/openai-compatible",
          "name": "DeepSeek",
          "options": {
            "baseURL": "https://api.deepseek.com/v1",
            "apiKey": "__KEY__"
          },
          "models": {
            "deepseek-chat": { "name": "DeepSeek Chat" }
          }
        }
      }
    }
  '';
in
{
  # key 只在 activation 时从 /run/agenix（或 macOS 的 /etc/agenix）读出并写入用户配置，
  # 仓库里永远只有占位符。
  home.activation.opencodeConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    cfg="$HOME/.config/opencode/opencode.json"
    keyfile=""
    if [ -r /etc/agenix/deepseek-api-key ]; then
      keyfile=/etc/agenix/deepseek-api-key
    elif [ -r /run/agenix/deepseek-api-key ]; then
      keyfile=/run/agenix/deepseek-api-key
    fi
    if [ -n "$keyfile" ]; then
      run mkdir -p "$HOME/.config/opencode"
      key=$(cat "$keyfile")
      printf '%s\n' ${lib.escapeShellArg configJson} | sed "s|__KEY__|$key|" > "$cfg"
      run chmod 600 "$cfg"
    fi
  '';
}
