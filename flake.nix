{
  description = "Genesis42 Apple Silicon workstation";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin";
    home-manager.url = "github:nix-community/home-manager";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, nix-darwin, home-manager, ... }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
      username = builtins.getEnv "GENESIS_USER";
      doctor = pkgs.callPackage ./packages/genesis-doctor.nix { };
    in {
      packages.${system} = {
        genesis-doctor = doctor;
        darwin-rebuild = nix-darwin.packages.${system}.darwin-rebuild;
      };
      checks.${system}.genesis-doctor = doctor;
      devShells.${system} = import ./modules/shells.nix pkgs;

      darwinConfigurations.mac =
        assert nixpkgs.lib.assertMsg (builtins.match "[a-zA-Z_][a-zA-Z0-9_-]*" username != null)
          "Set GENESIS_USER to your macOS account and pass --impure.";
        nix-darwin.lib.darwinSystem {
          modules = [
            ./configuration.nix
            home-manager.darwinModules.home-manager
            {
              system.primaryUser = username;
              users.users.${username}.home = "/Users/${username}";
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit doctor; };
                users.${username} = import ./home.nix;
              };
            }
          ];
        };
    };
}
