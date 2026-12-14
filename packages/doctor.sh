# Report availability without printing credentials, addresses or Git identity.
failed=0
check() {
  local label="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    printf 'ok       %s\n' "$label"
  else
    printf 'missing  %s\n' "$label"
    failed=1
  fi
}
for tool in nix brew git ssh just go java mvn node python3 ruby kubectl; do
  check "$tool" command -v "$tool"
done
check "Git name" git config --get user.name
check "Git email" git config --get user.email
check "SSH signing" git config --get gpg.format '^ssh$'
check "Automatic commit signing" git config --type=bool --get commit.gpgsign '^true$'
check "Signing public key" test -s "$HOME/.ssh/id_ed25519.pub"
check "Local verification list" test -s "$HOME/.config/git/allowed_signers"
exit "$failed"
