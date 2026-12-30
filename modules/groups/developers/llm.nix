{ inputs
, ...
}:
{
  flake.modules.nixos.llm = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      nur.repos.hol1kgmg.herdr
      inputs.claude-desktop-nix.packages.${pkgs.stdenv.hostPlatform.system}.default

      clojure-mcp-light
      pdf-mcp
      mcp-nixos
      opencode-desktop
    ] 
    ++ (with pkgs.unstable; [
      opencode
      opencode-claude-auth
      claude-code
      claude-code-router
      claude-monitor
      claude-mergetool

      # sandbox
      socat
      bubblewrap

      # mcp
      azure-mcp
      github-mcp-server
      aks-mcp-server
      mcp-gateway
      mcp-language-server
      mcp-server-filesystem
      mcp-server-memory
      opentofu-mcp-server
      playwright-mcp

    ]);
    
  };
}

