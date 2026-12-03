{ inputs
, ...
}:
{
  flake.modules.nixos.llm = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      nur.repos.hol1kgmg.herdr
      inputs.claude-desktop-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
      unstable.opencode-desktop
      unstable.opencode
      unstable.opencode-claude-auth
      unstable.claude-code
      unstable.claude-code-router
      unstable.claude-monitor
      unstable.claude-mergetool
      unstable.socat
      unstable.bubblewrap
    ];
    
  };
}

