# Give the Home Manager profile priority over earlier Homebrew installations.
genesis_profile="/etc/profiles/per-user/$(id -un)"
export PATH="$genesis_profile/bin:$HOME/.local/bin:$HOME/.ascii/bin:/opt/homebrew/opt/postgresql@16/bin:$PATH:/opt/homebrew/bin:/opt/homebrew/sbin"
unset genesis_profile
