{ inputs
, ...
}:
{
  # base settings for all nixOnDroidConfigurations (nix-on-droid, Android)

  flake.modules.nixOnDroid.system-phone = { pkgs, ... }: {
    environment.packages = with pkgs; [
      # nix-on-droid ships a very bare environment, these are the basics
      coreutils
      findutils
      diffutils
      gnugrep
      gnused
      gnutar
      gzip
      xz
      zip
      unzip
      which
      procps
      hostname
      man
      less
      openssh
      git
    ];

    nix = {
      substituters = [
        "https://nix-community.cachix.org"
        "https://szanko.cachix.org"
      ];
      trustedPublicKeys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "szanko.cachix.org-1:uyQ8WePh9+ex84PyjpdUIXRj5UYlXSCJ5ojECIwIkWw="
      ];
      extraOptions = ''
        experimental-features = nix-command flakes
        warn-dirty = false
        keep-outputs = true
      '';
    };

    user.shell = "${pkgs.zsh}/bin/zsh";

    #home-manager = {
    #  useGlobalPkgs = true;
    #  backupFileExtension = "hm-bak";
    #  config = {
    #    imports = with inputs.self.modules.homeManager; [
    #      cli-tools
    #      zsh
    #    ];
    #    home.stateVersion = "26.11";
    #  };
    #};
  };
}
