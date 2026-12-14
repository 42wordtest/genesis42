# Genesis42

One Apple Silicon Mac configuration. Nix builds the development tools and
Home Manager links the user files. During activation, nix-darwin generates a
Brewfile and asks an existing Homebrew installation to install missing software.

| Change | Edit |
| --- | --- |
| CLI tools, languages and dotfiles | [home.nix](home.nix) |
| Homebrew apps, databases and taps | [modules/homebrew.nix](modules/homebrew.nix) |
| Dock, Finder and appearance | [configuration.nix](configuration.nix) |
| Git preferences and signing | [modules/git-ssh.nix](modules/git-ssh.nix) |
| SSH client defaults | [config/ssh/config](config/ssh/config) |
| Temporary project toolchains | [modules/shells.nix](modules/shells.nix) |
| Workstation checks | [packages/doctor.sh](packages/doctor.sh) |

## Managing software

Add development tools to `home.packages` in [home.nix](home.nix). Go, Python,
Java and Node are available independently of the desktop apps. Manage native
apps and databases in [modules/homebrew.nix](modules/homebrew.nix).

After editing either file, run `just build` to check the change and `just apply`
to install it. When you uninstall an app manually, remove its cask from the
module so future setups skip it. Homebrew cleanup and automatic upgrades are
disabled, so removing an entry alone leaves installed software in place.

## First setup

Install [Determinate Nix](https://docs.determinate.systems/determinate-nix/)
and [Homebrew](https://brew.sh/) on Apple Silicon. Open a new terminal in this
checkout. Review disk space and the package lists before building. A full
workstation includes multiple large toolchains.

On a new Mac set `desktop = true` in the Homebrew module to install the
desktop apps. On the original Mac leave it off to avoid conflicts with
manually installed apps. The separate `extras` flag controls .NET, Redis Stack
and additional libraries. Check database compatibility and back up data
before enabling other database software. Use the App Store for Pages and Outlook.

```sh
export GENESIS_USER="$(id -un)"
nix flake check --impure --no-build
nix build --impure --no-link .#darwinConfigurations.mac.system
```

The first command supplies the local account without publishing it. The build
does not activate changes. Review the signing setup below before switching.
Back up any existing files at the managed destinations, especially
`~/.ssh/config` and `~/.config/git/config`. Merge existing host entries into
`~/.ssh/config.d/local.conf` and resolve file conflicts before activation.
Keep `~/.gitconfig` in place.

```sh
sudo env GENESIS_USER="$(id -un)" nix run .#darwin-rebuild -- switch --impure --flake .#mac
```

After the first switch, merge the following lines into the indicated startup
files. Remove duplicate Homebrew PATH overrides, theme setup and plugin
loading. Keep personal settings in `~/.config/genesis42/private.zsh` with
permissions 600. The configuration deliberately leaves startup files alone.

```sh
# ~/.zprofile
source "$HOME/.config/genesis42/login.sh"

# ~/.zshrc
source "$HOME/.config/genesis42/interactive.zsh"
```

Open a new login shell. Run `type -a git go python3 java node` to check which
executables your shell uses. In iTerm2, choose the Genesis42 profile.

## Git and SSH

Git reads your local name and email from `~/.gitconfig`. On another Mac set
them locally with `git config --global user.name` and
`git config --global user.email` followed by the appropriate value.
Use a verified email or your GitHub noreply address for public work.

Activation enables SSH signing for commits. The default key path is
`~/.ssh/id_ed25519`. Check the matching public fingerprint with
`ssh-keygen -lf ~/.ssh/id_ed25519.pub`. If you prefer another key, adjust
the reference in the Git module and the local verification helper together.
Only paths appear in Nix. Keep key contents outside the repository and store.

- Load the intended key with `ssh-add ~/.ssh/id_ed25519` if needed. A missing or inaccessible key can block commits.
- Run `sh scripts/allow-signing-key.sh` to add your local email and public key to the local Git verification list. Run it again after rotating keys.
- For GitHub verification, register the matching **public** key as a signing key in [GitHub settings](https://github.com/settings/keys). This is separate from SSH authentication.
- After your next signed commit, run `git verify-commit HEAD`. Repository-specific Git settings may override global defaults.

SSH reads private host definitions first. The shared defaults select the Git
user on GitHub, disable agent forwarding by default and set keepalives.
Test the resolved settings with `ssh -G github.com` without opening a connection.

## Everyday use

| Command | Effect |
| --- | --- |
| `just check` | Check tracked files, shell syntax, flake outputs and the Mac derivation |
| `just build` | Check and build without switching |
| `just apply` | Build and activate the Mac and Homebrew configuration |
| `just doctor` | Check required commands and Git setup without printing private values |
| `just update` | Refresh the dependency lockfile and show the changes |
| `just upgrade` | Update Nix inputs and apply in one step |
| `just expo-helper` | Optionally install the Expo tunnel helper under ~/.local with npm |

[flake.lock](flake.lock) pins the revisions and content hashes of nixpkgs,
nix-darwin and Home Manager. Commit the lockfile. Use `just update`, review
the diff, then run `just build` before switching. Reverting the config and
lockfile together lets you rebuild the earlier Nix environment. Homebrew
releases, npm downloads, service data and app state have separate lifecycles.
Stage new files with Git before a flake build.

## Temporary development environments

Run a command from this checkout or replace the dot with the checkout path
from another project. These shells use the same lockfile as the Mac.

```sh
nix develop .#python -c python -m pytest --version
nix develop .#go -c gopls version
nix develop .#java -c mvn --version
nix develop .#node -c tsc --version
```

For an interactive session use `nix develop .#python` and type `exit` when
finished. Python gets pytest, HTTPX and Ruff. Go gets gopls and Delve. Java
gets Maven and the Eclipse language server. Node gets pnpm and TypeScript.
Leaving the shell restores the parent environment. Downloads may remain cached
and changes to project files persist. These shells do not isolate untrusted code.

The custom [genesis-doctor package](packages/genesis-doctor.nix) is also
available through `nix run .#genesis-doctor` before activation. Missing
prerequisites produce a nonzero status. It checks presence and settings.
Use Git verification for cryptographic proof.
