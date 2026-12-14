{ config, ... }:
{
  # Git also reads ~/.gitconfig, where this Mac already keeps its identity.
  programs.git = {
    enable = true;
    settings = {
      tag.gpgSign = false;
      init.defaultBranch = "main";
      fetch.prune = true;
      push.autoSetupRemote = true;
      gpg.ssh.allowedSignersFile = "${config.home.homeDirectory}/.config/git/allowed_signers";
    };
    signing = {
      format = "ssh";
      key = "${config.home.homeDirectory}/.ssh/id_ed25519";
      signByDefault = true;
    };
  };

  # The local include takes precedence. Avoid embedding hosts or keys in Nix.
  home.file.".ssh/config".source = ../config/ssh/config;
}
