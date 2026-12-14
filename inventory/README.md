# Mac software inventory

This inventory keeps the newest version observed on the Apple Silicon Mac on
14 December 2026. The Nix modules select packages for installation. Homebrew
resolves available releases and may pull in additional versions of libraries.

## Why did Homebrew report 140 packages?

The [original receipts](https://github.com/42wordtest/genesis42/blob/263b90c32725ce508d19625b51a2cd71eb3e447e/inventory/formulae.json)
contained 140 formula names. Homebrew marked 40 as explicitly requested. The
other 100 included supporting libraries such as libpng, zstd and libuv.
Seven casks were counted separately. Grouping versioned names by family leaves
[131 formulae](formulae.json). Each entry preserves the request flag for the
retained formula. [Home Manager](../home.nix) selects everyday tools.

## Selected runtimes

| Tool | Newest local version |
| --- | --- |
| Node.js | 26.5.0 |
| Go | 1.25.3 |
| OpenJDK | 23.0.2 |
| Python | 3.13.3 (Homebrew revision 1) |
| PostgreSQL | 16.14 |
| Ruby | 3.4.4 |
| .NET SDK | 8.0.101 |

Back up databases and plan any necessary data migration before switching
database versions. Editing this inventory does not move data or uninstall software.

## Other records

- [Applications](applications.json) and [Homebrew casks](casks.json) overlap where Homebrew installed an app.
- [Global npm tools](npm.json) keep the highest recorded version of each package across installations. Home Manager supplies EAS and Netlify. The Expo tunnel helper is optional.
- [Python packages](python.json) and [Ruby gems](ruby.json) cover the selected Homebrew interpreters.
- [JetBrains plugins](jetbrains.json) cover the newest recorded profile for each IDE.

Terminal used the Basic profile. Ghostty used defaults. The iTerm2 profile
preserves appearance and keyboard preferences. MongoDB and Redis had launch
agents. Restore data separately before enabling services. Install Boat and
Codex from their vendors and sign in locally.

Project environments, credentials, private endpoints, command history and
database contents are excluded.
