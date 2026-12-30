{
  # PostgreSQL on the NFS export with weekly zstd backups
  # (ported from ~/nixos modules/services/postgresql.nix; expects /mnt/export2076 from vpsfree)
  flake.modules.nixos.postgresql = {
    services.postgresqlBackup = {
      enable = true;
      startAt = "Sun 01:15:00";
      location = "/mnt/export2076/backup/postgresql";
      databases = [
        "authentik"
      ];
      compression = "zstd";
      compressionLevel = 15;
    };

    services.postgresql = {
      enable = true;
      dataDir = "/mnt/export2076/postgresql";
      enableJIT = true;
    };
  };
}
