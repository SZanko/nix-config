{
  # mosh server, reachable from outside (ported from ~/nixos modules/services/mosh.nix)
  flake.modules.nixos.mosh = { pkgs, ... }: {
    programs.mosh = {
      enable = true;
      package = pkgs.mosh;
      withUtempter = true;
      openFirewall = true;
    };
  };
}
