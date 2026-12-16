# zsh completions
[[ -d /opt/brew/share/zsh/site-functions ]] && fpath+=(/opt/brew/share/zsh/site-functions)

## use fzf for search in zsh
source <(fzf --zsh)

## history
HISTSIZE=6000
SAVEHIST=5000
setopt extended_history
setopt hist_ignore_dups
setopt hist_ignore_space
setopt hist_expire_dups_first
unsetopt bang_hist

## shell
alias vi='vim'
alias ll='ls -lGa'

# jsc (mac only)
alias jsc=/System/Library/Frameworks/JavaScriptCore.framework/Versions/Current/Helpers/jsc

# git
alias gl='clear && git log --all --decorate --oneline --graph'
alias ga='git add .'
alias gc='git commit -v'
alias gs='clear && git status'
alias gd='git diff'

## Java
### installed Java versions
export JAVA_11_HOME=$(/usr/libexec/java_home -v11)
export JAVA_17_HOME=$(/usr/libexec/java_home -v17)
export JAVA_21_HOME=$(/usr/libexec/java_home -v21)

### version switching aliases
alias java11='export JAVA_HOME=$JAVA_11_HOME'
alias java17='export JAVA_HOME=$JAVA_17_HOME'
alias java21='export JAVA_HOME=$JAVA_21_HOME'

### default Java version 11
export JAVA_HOME=$JAVA_11_HOME

### python
alias python='python3'

# elixir
alias emt='clear && mix test'
alias eet='cd assets/elm && elm-test && cd ../..'

# fix Vips
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
export DISABLE_SPRING=true
export PATH="/usr/local/opt/curl/bin:$PATH"
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

## homebrew
export PATH="/opt/brew/sbin:$PATH"
export PATH="/opt/brew/bin:$PATH"

## rust
export PATH="$HOME/.cargo/bin:$PATH"

## prompt
eval "$(starship init zsh)"
