eval "$(/opt/homebrew/bin/brew shellenv zsh)"
export PATH="/opt/homebrew/opt/qt@6/bin:$PATH"
[ -f "/Users/ilyasemenov/.ghcup/env" ] && source "/Users/ilyasemenov/.ghcup/env"
export PATH="$HOME/.ghcup/bin:$PATH"
export PATH="$PATH:$HOME/go/bin"

# Created by `pipx` on 2026-04-03 17:54:09
export PATH="$PATH:/Users/ilyasemenov/.local/bin"

# Add the function to the environment variable in either Zsh or Bash
if [ -n "$ZSH_VERSION" ]; then
  preexec_functions+=(set_name)
elif [ -n "$BASH_VERSION" ]; then
  PROMPT_COMMAND='set_name'
fi

# Initialize zsh's completion system before third-party completions
autoload -Uz compinit
compinit

export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

# NO_COLOR can be inherited by GUI terminals and disables eza's file colors
unset NO_COLOR
alias ls='eza --color=auto --icons=auto --group-directories-first'
alias ll='eza --color=auto --long --icons=auto --git --group-directories-first'
alias la='eza --color=auto --long --all --icons=auto --git --group-directories-first'
alias lt='eza --tree --level=2 --icons=auto --group-directories-first'
alias cat='bat --paging=never'

# Smarter cd: keeps normal `cd` usage and learns frequently visited directories
eval "$(zoxide init zsh --cmd cd)"

# Informative two-line prompt (directory, Git, runtimes, duration and status)
eval "$(starship init zsh)"

# Portable zsh + Starship environment for interactive SSH sessions
sshp() {
  command xxh "$@"
}
