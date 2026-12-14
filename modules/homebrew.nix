{ lib, ... }:
let
  # Enable on a fresh Mac or after resolving manually installed app conflicts.
  desktop = false;
  extras = false;
in {
  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "none";
      autoUpdate = false;
      upgrade = false;
    };
    taps = [ "mongodb/brew" ] ++ lib.optional extras "redis-stack/redis-stack";
    brews = [
      "mongodb/brew/mongodb-community" "mongosh" "postgresql@16" "redis"
      "cocoapods" "watchman" "rbenv" "solidity"
    ] ++ lib.optionals extras [
      "boost" "edencommon" "fb303" "fbthrift" "fizz" "folly" "wangle"
    ];
    casks = [ "copilot-cli" "docker-desktop" "ghostty" ]
      ++ lib.optionals desktop [
        "chatgpt" "claude" "discord" "displaylink" "goland" "google-chrome"
        "grammarly-desktop" "gyazo" "intellij-idea" "iterm2" "obsidian"
        "pycharm" "rectangle" "slack" "spotify"
      ]
      ++ lib.optionals extras [ "dotnet-sdk" "redis-stack/redis-stack/redis-stack" ];
  };
}
