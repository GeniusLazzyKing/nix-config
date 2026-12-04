# agent CLI 环境变量（等价于 home-manager sessionVariables，交给 fish 自己导出）
# 说明：本仓库不走 programs.fish，HM 不会生成 conf.d/hm-session-vars.fish，所以单独放一份。
set -gx PI_TELEMETRY 0
set -gx PI_SKIP_VERSION_CHECK 1
set -gx OPENCODE_DISABLE_AUTOUPDATE 1
set -gx OPENCODE_CONFIG_CONTENT '{"share":"disabled"}'