{ pkgs, ... }:
{
  home.stateVersion = "26.05";
  home.packages = [ pkgs.just ];
  # Keep existing startup files and editor preferences intact.
  home.file = {
    ".config/genesis42/interactive.zsh".source = ./config/zsh/interactive.zsh;
    ".config/genesis42/login.sh".source = ./config/zsh/login.sh;
    "Library/Application Support/iTerm2/DynamicProfiles/Genesis42.json".source =
      ./config/iterm2/Genesis42.json;
  };
}
