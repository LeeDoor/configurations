if status is-interactive
	# Commands to run in interactive sessions can go here
end
# Add user command directories to PATH
fish_add_path ~/.local/bin ~/bin ~/.cargo/bin

# Shortcuts
alias n nvim
alias t tmux

# Directory listing shortcuts
alias ll 'ls -alF'
alias la 'ls -A'
alias l 'ls -CF'

# Use Vim-style command-line editing
fish_vi_key_bindings

# Oh My Posh prompt
oh-my-posh init fish --config /home/leedoor/.config/ohmyposh_prompt_config.json | source
