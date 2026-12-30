{
  # Media server stack, ported from ~/nixos modules/services/{jellyfin,jellyseerr,*arr}.nix.
  # Not enabled on any host (it was disabled everywhere in the old config as well).
  flake.modules.nixos.jellyfin = {
    services.jellyfin = {
      enable = true;
      openFirewall = false;
    };
  };

  flake.modules.nixos.jellyseerr = {
    services.seerr = { # formerly services.jellyseerr
      enable = true;
      openFirewall = false;
      port = 5055;
    };
  };

  flake.modules.nixos.lidarr = {
    services.lidarr = {
      enable = true;
      openFirewall = false;
    };
  };

  flake.modules.nixos.prowlarr = {
    services.prowlarr = {
      enable = true;
      openFirewall = false;
    };
  };

  flake.modules.nixos.radarr = {
    services.radarr = {
      enable = true;
      openFirewall = false;
    };
  };

  flake.modules.nixos.readarr = {
    services.readarr = {
      enable = true;
      openFirewall = false;
    };
  };

  flake.modules.nixos.sonarr = {
    services.sonarr = {
      enable = true;
      openFirewall = false;
      # expects the vpsfree NFS export
      dataDir = "/mnt/export2076/sonarr";
      settings.server.port = 8989;
    };
  };
}
