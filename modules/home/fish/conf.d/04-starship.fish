# Starship 提示符配置

# 检查 starship 是否已安装
if command -q starship
    starship init fish | source
else
    echo "Starship 未安装，使用默认 Fish 提示符"
end
