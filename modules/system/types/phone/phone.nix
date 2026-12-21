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
      # Local builds fail inside proot on Android ("getting pseudoterminal
      # attributes: Permission denied"), so every build goes to the desktop
      # (aarch64-linux via binfmt emulation). max-jobs = 0 also forces
      # preferLocalBuild derivations to the remote builder.
      # Needs ~/.ssh/id_ed25519 on the phone (no passphrase) authorized for
      # stefan@stefan-pc, with the host key already in ~/.ssh/known_hosts.
      extraOptions = ''
        experimental-features = nix-command flakes
        warn-dirty = false
        keep-outputs = true
        max-jobs = 0
        builders = ssh-ng://stefan@stefan-pc aarch64-linux /data/data/com.termux.nix/files/home/.ssh/id_ed25519 4 1 big-parallel
        builders-use-substitutes = true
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
