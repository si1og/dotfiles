export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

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
