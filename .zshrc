# Path additions
export PATH=$PATH:/home/ajna/bin
export PATH=$HOME/.local/bin:$PATH

# Reevaluate the prompt string each time it's displayed
setopt prompt_subst
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# History configuration
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
HISTDUP=erase
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Starship prompt
eval "$(starship init zsh)"

# Gobrew PATH
export PATH="$HOME/.gobrew/current/bin:$HOME/.gobrew/bin:$PATH"
export GOROOT="$HOME/.gobrew/current/go"

# Cursor function
c() {
  /usr/share/cursor/Cursor-0.49.6-x86_64.AppImage "${@:-.}" > /dev/null 2>&1 &
  disown
}

# nix-profile
if [ -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then
  . "$HOME/.nix-profile/etc/profile.d/nix.sh"
fi

# Aliases
alias reload="exec zsh"
alias zshrc="nvim ~/.zshrc"
alias cl="clear"
alias clean="sudo dnf clean all"
alias cat=bat
alias top=btop
alias update="sudo dnf update"
alias autoremove="sudo dnf autoremove"
alias ls="eza --all --icons=always"
alias ll="eza -l --icons --git -a"
alias lt="eza --tree --level=2 --long --icons --git"
alias tf="terraform"
alias awsume=". awsume"
alias sso="aws sso login --profile"
alias gco="git commit -m"
alias gp="git push"
alias ga="git add"
alias gs="git status"
alias kk='file=$(fzf --preview="bat --color=always {}") && vim "$file"'
alias fm="yazi"
alias ..="cd .."
alias k="kubectl"
alias d="docker"
alias cd=z

# Keybindings
bindkey -e
bindkey "^[[3~" kill-whole-line
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line

# Where to install Zinit
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
  echo "Installing Zinit…"
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

zinit ice depth=1       \
           lucid         \
           wait'!0'      \
           atload'_zsh_autosuggest_start'
zinit load zsh-users/zsh-autosuggestions

zinit ice depth=1 \
           lucid \
           wait'!0' \
           atinit'ZINIT[COMPINIT_OPTS]=-C; zicompinit; zicdreplay'
zinit load zdharma-continuum/fast-syntax-highlighting

zinit ice depth=1 \
           lucid \
           wait'!0'
zinit light marlonrichert/zsh-autocomplete

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"