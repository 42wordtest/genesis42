{ pkgs, doctor, ... }:
{
  imports = [ ./modules/git-ssh.nix ];
  home.stateVersion = "26.05";
  home.packages = with pkgs; [
    doctor just gh gnupg fswatch rsync tree neovim nmap
    go golangci-lint kubernetes-helm kind kubectl
    jdk27 maven nodejs_latest python3 uv poetry ruby_4_0
    eas-cli netlify-cli zsh zsh-autosuggestions zsh-syntax-highlighting
    oh-my-zsh
    btop
  ];

  # Leave the user's existing startup files intact.
  home.file = {
    ".config/genesis42/interactive.zsh".source = ./config/zsh/interactive.zsh;
    ".config/genesis42/login.sh".source = ./config/zsh/login.sh;
    "Library/Application Support/iTerm2/DynamicProfiles/Genesis42.json".source =
      ./config/iterm2/Genesis42.json;
  };
}
