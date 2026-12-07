{ inputs
, ...
}:
{
  flake.modules.nixos.llm = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      nur.repos.hol1kgmg.herdr
      inputs.claude-desktop-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ] 
    ++ (with pkgs.unstable; [
      opencode-desktop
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
      clojure-mcp-light
      aks-mcp-server
      mcp-gateway
      mcp-language-server
      mcp-nixos
      mcp-server-filesystem
      mcp-server-memory
      opentofu-mcp-server
      pdf-mcp
      playwright-mcp

    ]);
    
  };
}

