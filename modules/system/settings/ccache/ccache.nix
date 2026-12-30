{
  # ccache for selected heavy derivations (ported from ~/nixos modules/features/ccache.nix)
  # Note: "linux" in packageNames means the kernel is built locally instead of substituted.
  flake.modules.nixos.ccache = { config, ... }: {
    programs.ccache = {
      enable = true;
      packageNames = [
        "linux"
        "libav_all"
        "opencv"
      ];
    };
    nix.settings.extra-sandbox-paths = [ config.programs.ccache.cacheDir ];
  };
}
