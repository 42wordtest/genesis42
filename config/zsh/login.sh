# Shared login environment. Source from .zprofile or .bash_profile.
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
export PATH="$HOME/.local/bin:$HOME/.ascii/bin:$PATH"
if [ -n "${BASH_VERSION:-}" ]; then
  if command -v rbenv >/dev/null; then eval "$(rbenv init - bash)"; fi
  export NVM_DIR="$HOME/.nvm"
  if [ -s "$NVM_DIR/nvm.sh" ]; then . "$NVM_DIR/nvm.sh"; fi
fi
