export GENESIS_USER := `id -un`

default:
    @just --list

check:
    python3 scripts/check.py
    zsh -n config/zsh/interactive.zsh
    bash -n config/zsh/login.sh
    zsh -n config/zsh/login.sh
    sh -n scripts/allow-signing-key.sh
    nix flake check --impure --no-build
    nix eval --impure --raw .#darwinConfigurations.mac.system.drvPath

build: check
    nix build --impure --no-link .#darwinConfigurations.mac.system

apply: build
    sudo env GENESIS_USER="$GENESIS_USER" nix run .#darwin-rebuild -- switch --impure --flake .#mac

update:
    nix flake update
    git diff -- flake.lock

upgrade: update apply

doctor:
    nix run .#genesis-doctor

# Optional tunnel helper for Expo. Keep user-installed tools outside the Nix store.
expo-helper:
    npm install --global --prefix "$HOME/.local" @expo/ngrok@4.1.3
