{
  imports = [ ./modules/homebrew.nix ];
  nixpkgs.hostPlatform = "aarch64-darwin";
  nix.enable = false; # Determinate manages Nix.
  system.stateVersion = 6;
  system.defaults = {
    dock.tilesize = 47;
    finder.FXPreferredViewStyle = "Nlsv";
    NSGlobalDomain.AppleInterfaceStyle = "Dark";
  };
}
