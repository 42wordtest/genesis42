{
  imports = [ ./modules/homebrew.nix ];
  nixpkgs.hostPlatform = "aarch64-darwin";
  nix.enable = false; # Determinate manages Nix.
  system.stateVersion = 6;
  system.defaults = {
    CustomUserPreferences."com.googlecode.iterm2" = {
      TabViewType = 2; # Left
      TabStyleWithAutomaticOption = 5; # Minimal inherits the terminal background
      MinimalTabStyleBackgroundColorDifference = 0.031373; # Darken inactive tabs by 8/255
      HideTab = false;
      ShowFullScreenTabBar = true;
      LeftTabBarWidth = 180;
    };
    dock.tilesize = 47;
    finder.FXPreferredViewStyle = "Nlsv";
    NSGlobalDomain.AppleInterfaceStyle = "Dark";
  };
}
