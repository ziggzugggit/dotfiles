ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
	mkdir -p "$(dirname $ZINIT_HOME)"
	git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

autoload -U colors && colors

PROMPT='%F{magenta}%n@%m %F{cyan}%~ %# %f'

export CLICOLOR=1
export LSCOLORS=GxFxCxDxBxegedabagaced

source "${ZINIT_HOME}/zinit.zsh"

alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
