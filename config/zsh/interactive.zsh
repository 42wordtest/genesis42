# Source from an interactive Zsh session. Personal overrides stay outside Git.
[[ -o interactive ]] || return 0
typeset -U path PATH
path=(/opt/homebrew/opt/postgresql@16/bin /opt/homebrew/bin "$HOME/.local/bin" "$HOME/.ascii/bin"
      /opt/homebrew/opt/openjdk/bin /opt/homebrew/opt/ruby/bin
      /opt/homebrew/sbin $path)
export PATH

if [[ -z ${ZSH_CACHE_DIR-} && -r "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]]; then
  export ZSH="$HOME/.oh-my-zsh"
  ZSH_THEME=apple
  plugins=(git)
  source "$ZSH/oh-my-zsh.sh"
fi

alias k='kubectl'
alias reload='source ~/.zshrc'
alias gs='git status'
alias mci='mvn clean install'
alias spawn='git clone'
bindkey '^L' kill-whole-line
reload_zsh() { source "$HOME/.zshrc" && print 'Zsh profile reloaded'; }

# Optional private destinations and a personal text shortcut.
if [[ -r "$HOME/.config/genesis42/private.zsh" ]]; then
  source "$HOME/.config/genesis42/private.zsh"
fi
alias app-server='boat ssh "${BOAT_APP_SERVER:?Set BOAT_APP_SERVER locally}"'
alias codex-dev='boat ssh "${BOAT_CODEX_DEV:?Set BOAT_CODEX_DEV locally}"'
alias meron='print -r -- "${GENESIS_GREETING:?Set GENESIS_GREETING locally}"'
check_proxy() {
  [[ -n ${GENESIS_PROXY_URL-} && -n ${GENESIS_TEST_URL-} ]] ||
    { print -u2 'Set both proxy and test URLs locally'; return 1; }
  curl --silent --max-time 15 --fail --proxy "$GENESIS_PROXY_URL" \
    --output /dev/null --write-out 'HTTP %{http_code}\n' "$GENESIS_TEST_URL"
}

if (( ! ${+functions[_zsh_autosuggest_start]} )) && [[ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi
if (( ! ${+functions[_zsh_highlight]} )) && [[ -r /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
