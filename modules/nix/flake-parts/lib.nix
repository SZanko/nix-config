{
  inputs,
  lib,
  ...
}:
{
  # Helper functions for creating system / home-manager configurations

  options.flake.lib = lib.mkOption {
    type = lib.types.attrsOf lib.types.unspecified;
    default = { };
  };

  config.flake.lib = {

    mkNixos = hostSystem: name: {
      ${name} = inputs.nixpkgs.lib.nixosSystem {
        modules = [
          inputs.self.modules.nixos.${name}
          { nixpkgs.hostPlatform = lib.mkDefault hostSystem; }
        ];
      };
    };

    mkDarwin = hostSystem: name: {
      ${name} = inputs.nix-darwin.lib.darwinSystem {
        modules = [
          inputs.self.modules.darwin.${name}
          { nixpkgs.hostPlatform = lib.mkDefault hostSystem; }
        ];
      };
    };

    mkNixOnDroid = hostSystem: name: {
      ${name} = inputs.nix-on-droid.lib.nixOnDroidConfiguration {
        pkgs = import inputs.nixpkgs {
          system = hostSystem;
          config.allowUnfree = true;
          overlays = [ inputs.nix-on-droid.overlays.default ];
        };
        #home-manager-path = inputs.home-manager.outPath;
        modules = [
          inputs.self.modules.nixOnDroid.${name}
        ];
      };
    };

    #mkHomeManager = system: name: {
    #  ${name} = inputs.home-manager.lib.homeManagerConfiguration {
    #    pkgs = inputs.nixpkgs.legacyPackages.${system};
    #    modules = [
    #      inputs.self.modules.homeManager.${name}
    #    ];
    #  };
    #};

  };
}
