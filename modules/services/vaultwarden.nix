{
  # Vaultwarden on PostgreSQL (ported from ~/nixos modules/services/vaultwarden.nix).
  # Not enabled on any host (it was disabled in the old config as well).
  flake.modules.nixos.vaultwarden = {
    services.vaultwarden = {
      enable = true;
      dbBackend = "postgresql";
      # backupDir is only supported for sqlite; add "vaultwarden" to the postgresql
      # module's postgresqlBackup.databases instead if this gets enabled.
      config = {
        ROCKET_PORT = 9029;
        ROCKET_ADDRESS = "0.0.0.0";
      };
    };
  };
}
