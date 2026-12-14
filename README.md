# Genesis42

An Apple Silicon Mac setup with Homebrew packages, Zsh preferences, editor
settings and an optional nix-darwin configuration. Start with the
[software inventory](inventory/README.md) to see the newest versions found on the original Mac.

## Check an existing Mac

From the repository root, run the following with Homebrew, Python 3 and Ruby available.

```sh
brew bundle check --no-upgrade --file=Brewfile
python3 scripts/check.py
zsh -n config/zsh/interactive.zsh
```

These checks leave the installed software and startup files alone. The checks
inspect tracked files for common personal data patterns. Review changes manually
and run Gitleaks as well before publishing.

## Restore on a new Mac

1. Install the [Apple command line tools](https://developer.apple.com/xcode/resources/) and [Homebrew](https://brew.sh/). Clone this repo and open its directory.
2. Review [Brewfile](Brewfile) for everyday developer tools, databases and three casks. Install with `brew bundle install --no-upgrade --file=Brewfile`. No cleanup or service startup is requested.
3. Review [Brewfile.apps](Brewfile.apps) for desktop apps. Skip anything installed manually, then run `brew bundle install --no-upgrade --file=Brewfile.apps`. This selects current Spotify. Use the App Store for Pages and Outlook.
4. Pick individual items from [Brewfile.extra](Brewfile.extra) only as needed. It covers optional libraries, .NET and Redis Stack.
5. Configure the shell and editors below. Authenticate separately on each Mac.

Homebrew resolves current dependencies. Treat recorded versions as migration
information. Keep project dependencies in each project's own lockfiles.

## Shell

Install [Oh My Zsh](https://ohmyz.sh/) for the apple theme and Git plugin.
For a preview from the repo root, run `zsh -f`, then
`source ./config/zsh/interactive.zsh`. Use `exit` to return.

On a fresh setup, use the following commands to create two links. Skip this
step if using Home Manager below. The links need the checkout to stay in place.

```sh
mkdir -p ~/.config/genesis42
ln -s "$PWD/config/zsh/login.sh" ~/.config/genesis42/login.sh
ln -s "$PWD/config/zsh/interactive.zsh" ~/.config/genesis42/interactive.zsh
```

Merge these two source lines into their indicated files. Preserve private
settings locally. Remove duplicate plugin and theme setup before sourcing.

```sh
# ~/.zprofile (also usable in ~/.bash_profile)
source "$HOME/.config/genesis42/login.sh"

# ~/.zshrc
source "$HOME/.config/genesis42/interactive.zsh"
```

Keep private shell settings in `~/.config/genesis42/private.zsh` outside
the checkout. Set permissions to 600 and use a local credential manager.

## Editors and tools

- **iTerm2** — Copy [Genesis42.json](config/iterm2/Genesis42.json) into `~/Library/Application Support/iTerm2/DynamicProfiles/` or let Home Manager link it. Choose Genesis42 in Profiles.
- **VS Code** — Merge [settings.json](config/vscode/settings.json) into User Settings JSON.
- **Node** — Check `which npm` before installing global tools. Preview `python3 scripts/restore.py npm --dry-run`. Remove the preview flag to install the recorded Expo ngrok, EAS and Netlify CLI versions.
- **JetBrains** — Use the [plugin list](inventory/jetbrains.json) to select compatible plugins in each IDE.

## Optional Nix setup

This layer sets a 47-point Dock, Finder list view and dark appearance, installs
Just and links the shell fragments and iTerm2 profile. Homebrew stays separate.
The flake reads the local account name at evaluation time. It assumes a standard
macOS home directory and [Determinate Nix](https://docs.determinate.systems/determinate-nix/).

```sh
export GENESIS_USER="$(id -un)"
nix flake lock
git add flake.lock
nix build --impure --no-link .#darwinConfigurations.mac.system
```

Review the lockfile and commit it after testing. If the build succeeds and you
want to activate system changes, use the following first switch. Back up startup
files first. Resolve any conflicts with existing files before proceeding.

```sh
sudo env GENESIS_USER="$(id -un)" nix run github:nix-darwin/nix-darwin#darwin-rebuild -- switch --impure --flake .#mac
```

Open a new terminal and use `just` to list tasks. Run `just check` for local
checks, `just build` to build the Mac configuration or `just apply` to switch.
Stage new files before a Nix build. Use `just update` to review Nix dependency
changes. Homebrew installs remain separate via `just brew-install` and `just apps`.

## Maintenance

Add new everyday packages to Brewfile, edit tracked preferences here and
commit working changes. Keep one version per tool in the inventory. Never commit
a raw shell profile, credentials, private machine addresses or an entire app
support directory. Keep personal data and database backups separately.
