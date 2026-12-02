# Gruvbox Dark 主题配色 (中等对比度)
# 背景色和前景色
set -g fish_color_normal EBDBB2  # 默认文本颜色 (前景色)
set -g fish_color_autosuggestion 928374  # 自动建议的文本颜色

# 语法高亮颜色
set -g fish_color_command 83A598        # 命令名
set -g fish_color_param 8EC07C          # 命令参数
set -g fish_color_redirection FABD2F     # I/O重定向
set -g fish_color_quote B8BB26          # 引用
set -g fish_color_comment 928374         # 注释
set -g fish_color_error FB4934           # 错误信息
set -g fish_color_escape D3869B          # 转义字符
set -g fish_color_operator FABD2F        # 操作符 (例如 '&' 和 ';')
set -g fish_color_end A89984             # 流程控制结束符 (例如 'end')
set -g fish_color_cwd 689D6A             # 当前工作目录（在提示符中）
set -g fish_color_user 83A598            # 用户名（在提示符中）
set -g fish_color_host 83A598            # 主机名（在提示符中）
set -g fish_color_status FB4934           # 非零退出码的状态指示器
set -g fish_color_search_match --background=3C3836 # 搜索高亮的背景色
set -g fish_color_selection --background=3C3836   # 选中文本的背景色
set -g fish_color_valid_path --underline # 有效路径的下划线样式

# 分页器颜色
set -g fish_pager_color_prefix 83A598        # 补全项的前缀（如路径）
set -g fish_pager_color_completion EBDBB2     # 补全项的描述
set -g fish_pager_color_description 928374    # 补全项的描述
set -g fish_pager_color_progress FABD2F       # 进度条
