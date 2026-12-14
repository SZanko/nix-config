{
  lib,
  flake-parts-lib,
  ...
}:
{
  # flake-parts has no nix-on-droid module,
  # so we have to manually add flake.nixOnDroidConfigurations

  options = {
    flake = flake-parts-lib.mkSubmoduleOptions {
      nixOnDroidConfigurations = lib.mkOption {
        type = lib.types.lazyAttrsOf lib.types.raw;
        default = { };
      };
    };
  };
}
