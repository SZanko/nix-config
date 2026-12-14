{
  # home-manager counterpart of the nixos/darwin cli-tools (used e.g. by nix-on-droid)

  flake.modules.homeManager.cli-tools =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        github-cli
        ncdu
        tmux
        tree
        htop
        wget
        curl
        inetutils
        unzip
        fd
        ripgrep
        yazi
        difftastic
        bat
      ];

      programs = {
        neovim = {
          enable = true;
          defaultEditor = true;
          viAlias = true;
          vimAlias = true;
        };

        direnv = {
          enable = true;
          enableZshIntegration = true;
          enableBashIntegration = true;
          nix-direnv.enable = true;
        };

        git = {
          enable = true;
          lfs.enable = true;
          settings = {
            init.defaultBranch = "master";
            url."https://github.com/".insteadOf = [
              "gh:"
              "github:"
            ];
          };
        };
      };
    };
}
