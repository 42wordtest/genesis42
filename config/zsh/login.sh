# Shared login environment. Source from .zprofile or .bash_profile.
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
export PATH="$HOME/.local/bin:$HOME/.ascii/bin:$PATH"
export PATH="/opt/homebrew/opt/postgresql@16/bin:/opt/homebrew/bin:/opt/homebrew/opt/openjdk/bin:/opt/homebrew/opt/ruby/bin:$PATH"
