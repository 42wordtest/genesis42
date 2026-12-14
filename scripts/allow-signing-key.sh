#!/bin/sh
# Run once per account. Never send keys or the identity to the Nix store.
set -eu
umask 077
email=$(git config --global --get user.email)
case "$email" in
  ''|*[!a-zA-Z0-9@._+-]*) echo "Check your Git email first" >&2; exit 1 ;;
esac
pub="$HOME/.ssh/id_ed25519.pub"
ssh-keygen -lf "$pub" >/dev/null
read -r algorithm key comment < "$pub"
test "$algorithm" = ssh-ed25519
dir="$HOME/.config/git"
mkdir -p "$dir"
file="$dir/allowed_signers"
entry="$email namespaces=\"git\" $algorithm $key"
if [ -L "$file" ]; then echo "Review existing symlink first" >&2; exit 1; fi
if ! grep -Fqx -e "$entry" "$file" 2>/dev/null; then
  printf '\n%s\n' "$entry" >> "$file"
fi
