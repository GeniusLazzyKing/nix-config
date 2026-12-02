if status is-interactive
	set -U fish_greeting "🐟 Welcome to Back!"
	# 启用 vi 键绑定
	fish_vi_key_bindings
	# 加载配置片段（按数字顺序）
	for file in ~/.config/fish/conf.d/*.fish
		source $file
	end
	# 加载自定义函数
	for file in ~/.config/fish/functions/*.fish
		source $file
	end
end
