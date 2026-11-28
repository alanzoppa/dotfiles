# Path to your oh-my-zsh configuration.

#DISABLE_AUTO_UPDATE="true"

#COMPLETION_WAITING_DOTS="true"

#function tea {
    #sleep $1 | pv -t -N "Tea steeping for" && say "Tea is ready" && zenity --info --text="Tea is ready"
#}

#export TERM='xterm-256color'
#autoload -U compinit && compinit
#[[ -s $HOME/.tmuxinator/scripts/tmuxinator ]] && source $HOME/.tmuxinator/scripts/tmuxinator

#PATH="/usr/local/share/npm/bin:$PATH"
#PATH="~/local_dev/8b/bin:$PATH"
#PATH=$PATH:/usr/local/sbin

alias lt='ls -t'
alias lta='ls -ta'

setopt auto_cd
setopt auto_pushd



autoload -U compinit && compinit 
autoload -U edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

git config --global alias.l "log --color --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr)%C(bold blue)<%an>%Creset' --abbrev-commit"
export ZSH=$HOME/.oh-my-zsh 
export ZSH_CUSTOM=$HOME/.zsh_custom
plugins=(git)
export ZSH_THEME='alantheme'
export DOTFILES_DIR=$HOME/.dotfiles
export CHROMIUM_USER_FLAGS="--disk-cache-dir=/tmp/chrome/cache --disk-cache-size=419430400"
function ssh-copy-id {
    local key_file="${SSH_COPY_ID_KEY:-$(ls ~/.ssh/*.pub 2>/dev/null | head -1)}"
    if [[ -z "$key_file" || ! -f "$key_file" ]]; then
        echo "No public key found in ~/.ssh/" >&2
        return 1
    fi
    cat "$key_file" | ssh $1 "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"
}

bindkey -e
bindkey '^[[1;9C' forward-word
bindkey '^[[1;9D' backward-word

source $ZSH/oh-my-zsh.sh

# Load zsh syntax highlighting
if [[ -f ~/.zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source ~/.zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Source host-specific and local overrides
if [[ -a ~/.zshrc.local ]]; then
    source ~/.zshrc.local
fi

if [[ -a ~/.$(hostname)_zshrc ]]; then
    source ~/.$(hostname)_zshrc
fi


# opencode
export PATH=/home/alan/.opencode/bin:$PATH

# Added by OpenAgents installer
export PATH="/home/alan/.openagents/nodejs/bin:/home/alan/.openagents/nodejs/node_modules/.bin:$PATH"
