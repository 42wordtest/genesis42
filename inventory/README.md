# Local software inventory

Captured 14 December 2026 on an Apple Silicon Mac running macOS 26.5.2.
The JSON files are reference snapshots. Only the npm tool selection and VS Code
extension identifiers feed the optional restore helper.

| File | Coverage |
| --- | --- |
| [applications.json](applications.json) | 20 top-level app bundles in Applications, including Safari and an old Spotify bundle |
| [formulae.json](formulae.json) | 140 Homebrew formulae with receipt versions. Homebrew marked 40 explicitly requested |
| [casks.json](casks.json) | Seven casks. Redis Stack includes its server and RedisInsight. Installer IDs are omitted |
| [npm.json](npm.json) | Global packages under Homebrew, a standalone Node install and two NVM versions |
| [python.json](python.json) | Distribution metadata under Homebrew site-packages, including duplicate metadata where present |
| [ruby.json](ruby.json) | Non-default gemspec files for system Ruby and rbenv |
| [jetbrains.json](jetbrains.json) | Plugin directories across IDE profiles. Older profiles may be inactive |

## Runtimes and services

- Homebrew Node 26.5.0 was first on PATH. Node 22 was also installed. Standalone Node 20.9.0 and NVM versions 20.5.1 and 20.9.0 coexist. NVM's default alias was node.
- Homebrew Go 1.25.3 took priority over Go 1.24.9 and standalone Go 1.25.1. Two old shell entries pointed to a missing versioned directory. No Go tools were found in the standard user bin directory.
- Java 21 was first on PATH. The machine also had Homebrew Java 17 and 23 and standalone JDK 22.0.1.
- Python 3.13 was linked as python3. uv had managed CPython 3.12.13. No uv tool installs were found.
- rbenv had Ruby 3.0.0 alongside system and Homebrew Ruby. CocoaPods appeared in multiple installations.
- The .NET SDK directory contained 8.0.101. Install a matching SDK separately for projects that require it.
- MongoDB Community and Redis had user launch agents. This does not establish whether they were running. Restore data separately before enabling services. PostgreSQL 14 was linked and 16 was also installed.
- Taps recorded were mongodb/brew, redis-stack/redis-stack, homebrew/services and homebrew/cask-versions. The last two are omitted from the install lists.
- Local command launchers included Boat, Codex and its code-mode host. Install these from their vendors. Sign in locally and use Boat's own shell integration for conversation tracking.

## Desktop and terminal

The account uses system Zsh with Oh My Zsh, the apple theme and the git plugin.
The Homebrew Zsh binary is also installed. The login fragment preserves Homebrew
and user tool paths. Bash can load rbenv and NVM. The interactive fragment keeps
the Java 21 path, removes duplicate PATH entries and omits an ineffective
`set linenumbers` shell command. The original noninteractive Zsh setup also
added the Boat directory. Add it to your local .zshenv if scripts need it.

Terminal used the Basic profile. Ghostty's native config contained comments only.
The iTerm2 profile preserves font, colors, dimensions, scrolling and Option-key
preferences under a fresh profile ID. VS Code left preferences and 19 extension
records, but its command pointed at a missing download. Reinstall it if needed.
Chrome web shortcuts included Docs, Gmail, Drive, Sheets, Slides and YouTube.
Restore these from the browser. App Store receipts were present for Pages and Outlook.

The scope is system and user tooling. Project environments, dependency caches,
containers, database contents, browser profiles, sign-ins, command history,
Git identity, host identifiers, private endpoints and raw preference files are excluded.
