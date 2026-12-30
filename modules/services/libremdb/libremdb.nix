{ inputs
, ...
}:
{
  # libremdb (IMDb frontend) container behind anubis
  # (ported from ~/nixos modules/services/libremdb.nix)
  flake.modules.nixos.libremdb = {
    imports = with inputs.self.modules.nixos; [
      anubis
    ];

    virtualisation.oci-containers.containers.libremdb = {
      image = "quay.io/pussthecatorg/libremdb:latest";
      extraOptions = [ "--network=host" ];
      autoStart = true;
      environmentFiles = [ ./libremdb.env ];
    };

    users.users.libremdb = {
      isNormalUser = true;
      extraGroups = [ "podman" ];
      home = "/var/lib/libremdb";
      group = "libremdb";
      linger = false;
    };
    users.groups.libremdb = { };

    services = {
      redis.servers.libremdb = {
        enable = true;
        port = 6381;
      };

      anubis.instances.libremdb = {
        enable = true;
        settings = {
          BIND = "/run/anubis/anubis-libremdb/http";
          METRICS_BIND = "/run/anubis/anubis-libremdb/metrics";
          TARGET = "http://localhost:9033";
        };
      };
    };
  };
}
