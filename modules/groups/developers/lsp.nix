{
  # Language servers available system-wide (ported from ~/nixos modules/features/lsp.nix)
  flake.modules.nixos.lsp = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      yaml-language-server
      vue-language-server
      vim-language-server
      vala-language-server
      typescript-language-server
      twig-language-server
      tooling-language-server
      tailwindcss-language-server
      systemd-language-server
      python3Packages.jedi-language-server
      nginx-language-server
      mdx-language-server
      lua-language-server
      kotlin-language-server
      jdt-language-server
      java-language-server
      haskell-language-server
      docker-language-server
      cmake-language-server
      bash-language-server
      awk-language-server
      autotools-language-server
      astro-language-server
      arduino-language-server
      angular-language-server
    ];
  };
}
