default:
    @just --list

check:
    python3 scripts/check.py
    zsh -n config/zsh/interactive.zsh
    bash -n config/zsh/login.sh
    zsh -n config/zsh/login.sh

brew-check:
    brew bundle check --no-upgrade --file=Brewfile

brew-install:
    brew bundle install --no-upgrade --file=Brewfile

apps:
    brew bundle install --no-upgrade --file=Brewfile.apps

build: check
    GENESIS_USER="$(id -un)" nix build --impure --no-link .#darwinConfigurations.mac.system

apply: build
    sudo env GENESIS_USER="$(id -un)" "$(command -v darwin-rebuild)" switch --impure --flake .#mac

update:
    nix flake update
    git diff -- flake.lock

extensions:
    python3 scripts/restore.py vscode

npm-tools:
    python3 scripts/restore.py npm
