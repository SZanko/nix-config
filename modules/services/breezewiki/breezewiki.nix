{ inputs
, ...
}:
{
  # BreezeWiki (Fandom frontend) container behind anubis
  # (ported from ~/nixos modules/services/breezewiki.nix)
  flake.modules.nixos.breezewiki = {
    imports = with inputs.self.modules.nixos; [
      anubis
    ];

    virtualisation.oci-containers.containers.breezewiki = {
      image = "quay.io/pussthecatorg/breezewiki:latest";
      volumes = [ "${./breezewiki.ini}:/app/config.ini" ];
      extraOptions = [ "--network=host" ];
      autoStart = true;
    };

    services.anubis.instances.breezewiki = {
      enable = true;
      settings = {
        BIND = "/run/anubis/anubis-breezewiki/http";
        METRICS_BIND = "/run/anubis/anubis-breezewiki/metrics";
        TARGET = "http://localhost:10416";
      };
    };

    systemd.services.podman-breezewiki = {
      description = "Breezewiki a Fandom Frontend";
      serviceConfig = {
        DynamicUser = false;
        LockPersonality = true;
        PrivateDevices = true;
        PrivateTmp = true;
        ProtectClock = true;
        ProtectControlGroups = false;
        ProtectHome = true;
        ProtectHostname = false;
        ProtectKernelLogs = false;
        ProtectKernelModules = true;
        ProtectKernelTunables = true;
        ProtectProc = "invisible";
        RestrictAddressFamilies = [
          "AF_INET"
          "AF_INET6"
          "AF_UNIX"
        ];
        RestrictRealtime = true;
        RestrictSUIDSGID = true;
        SystemCallArchitectures = "native";
        SystemCallFilter = [
          "~@reboot"
          "~@swap"
          "~@obsolete"
          "~@cpu-emulation"
          "~@clock"
          "~@debug"
        ];
        CapabilityBoundingSet = [
          "~CAP_SYS_BOOT"
        ];
      };
    };
  };
}
