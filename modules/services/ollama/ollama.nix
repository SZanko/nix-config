{
  # Local LLM runtime (ported from ~/nixos modules/services/ollama.nix)
  flake.modules.nixos.ollama = { pkgs, ... }: {
    services.ollama = {
      enable = true;
      openFirewall = false;
      # CUDA build; replaces the old `acceleration = "cuda"` option
      package = pkgs.ollama-cuda;
      port = 11434;
      host = "localhost";
    };
  };

  # Web UI for ollama (ported from ~/nixos modules/services/ollama-webui.nix)
  flake.modules.nixos.ollama-webui = { config, ... }: {
    services.nextjs-ollama-llm-ui = {
      enable = true;
      port = 9034;
      ollamaUrl = "http://localhost:${toString config.services.ollama.port}";
    };
  };
}
