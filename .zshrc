export ZSH="$HOME/.oh-my-zsh"
export EDITOR=nvim:

bindkey "^[[1;3C" forward-word
bindkey "^[[1;3D" backward-word

ZSH_THEME="robbyrussell"


plugins=(git)

source $ZSH/oh-my-zsh.sh

if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
	if tmux list-sessions &> /dev/null; then
		tmux attach
	else
		tmux new-session
	fi
fi

export PATH=$PATH:/Users/carlosdelarosa/.local/bin:/Users/carlosdelarosa/go/bin

alias ll="ls -lRa"
