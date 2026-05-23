#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
export PATH=~/.npm-global/bin:$PATH
# Starship prompt
eval "$(starship init bash)"

# Zoxide (replaces cd)
eval "$(zoxide init bash)"

# fzf — fuzzy history with Ctrl+r, fuzzy file search with Ctrl+t
eval "$(fzf --bash)"

# Aliases
alias ls='eza --icons'
alias ll='eza --icons -la --git'
alias lt='eza --icons --tree --level=2'
alias cat='bat'
alias grep='rg'
alias find='fd'
alias help='tldr'
alias cd='z'

# Better history
HISTSIZE=10000
HISTFILESIZE=10000
HISTCONTROL=ignoredups
# ignoredups = don't save duplicate commands
shopt -s histappend
# histappend = append to history instead of overwriting on exit

# yazi — cd on quit
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}
