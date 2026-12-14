{ inputs
, ...
}:
{
  # Nix-enabled environment for Android devices
  # https://github.com/nix-community/nix-on-droid

  flake-file.inputs = {
    nix-on-droid = {
      url = "github:nix-community/nix-on-droid";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
  };
}
