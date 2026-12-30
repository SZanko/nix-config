{ inputs
, ...
}:
{
  # Daily unattended upgrade from this flake with a fresh nixpkgs
  # (ported from ~/nixos modules/features/autoupgrade.nix)
  flake.modules.nixos.autoupgrade = {
    nix.settings.auto-optimise-store = true;
    system.autoUpgrade = {
      enable = true;
      flake = inputs.self.outPath;
      flags = [
        "--update-input"
        "nixpkgs"
        "--no-write-lock-file"
        "-L" # print build logs
      ];
      dates = "daily";
      randomizedDelaySec = "45min";
    };
  };
}
