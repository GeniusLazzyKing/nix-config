# ╔═══════════════════════════════════════════════════════════════════════════╗
# ║                                FZF CONFIG                                 ║
# ╚═══════════════════════════════════════════════════════════════════════════╝

# Initialize fzf key bindings and completion
fzf --fish | source

# Set Ripgrep configuration path
# Note: Fish uses `set -gx` to set global environment variables.
set -gx RIPGREP_CONFIG_PATH $XDG_CONFIG_HOME/ripgreprc

# FZF default commands
set -gx FZF_DEFAULT_COMMAND "rg --files"
set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND

# FZF options
# Note: Fish uses single quotes for multi-line strings without interpretation.
# The backslash at the end of the line is not needed.
set -gx FZF_CTRL_T_OPTS '
--info=inline --preview "head -n 20 {}"'
# Explanation for disabling preview: The original comment suggests intent to disable.
# The above line sets a preview. To disable it, you could remove the --preview part or set it to empty.
# To truly disable preview for CTRL_T, you could use:
# set -gx FZF_CTRL_T_OPTS '--info=inline'

set -gx FZF_CTRL_R_OPTS "
--height=100%
--prompt='History > '"

set -gx FZF_DEFAULT_OPTS " \
--color=bg+:#3c3836,bg:#282828,spinner:#fabd2f,hl:#fe8019 \
--color=fg:#ebdbb2,header:#fe8019,info:#83a598,pointer:#ebdbb2 \
--color=marker:#ebdbb2,fg+:#ebdbb2,prompt:#b8bb26,hl+:#fb4934
--color=border:#ebdbb2
--no-scrollbar"

# Keybindings adjustments
# Note: The original Bash bindings for manipulating Alt-C (ec) and setting it to no-op (nop)
# are specific to Bash's readline library. In Fish, key bindings are managed differently.
# The equivalent Fish binding for Alt-C (typically directory switching) is usually set by `fzf --fish | source`.
# If you need to modify or unset a specific fzf binding in Fish, use the `bind` command.
# For example, to erase the default Alt-C binding set by fzf:
# bind -e \eced
# And to set it to a no-op function:
# bind \ec 'true'
# However, it's recommended to check if the default fzf bindings work for you first before overriding.
# Uncomment the following lines only if you need to disable the default Alt-C binding.
# bind -e \ec
# bind \ec 'true'

# ╔═══════════════════════════════════════════════════════════════════════════╗
# ║                              END OF FZF CONFIG                            ║
# ╚═══════════════════════════════════════════════════════════════════════════╝
