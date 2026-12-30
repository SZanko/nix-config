{ inputs
, ...
}:
{
  # Quetre (Quora frontend) container behind anubis
  # (ported from ~/nixos modules/services/quetre.nix)
  flake.modules.nixos.quetre = {
    imports = with inputs.self.modules.nixos; [
      anubis
    ];

    virtualisation.oci-containers.containers.quetre = {
      image = "quay.io/pussthecatorg/quetre:latest";
      extraOptions = [ "--network=host" ];
      autoStart = true;
      environmentFiles = [ ./quetre.env ];
    };

    users.users.quetre = {
      isNormalUser = true;
      extraGroups = [ "podman" ];
      home = "/var/lib/quetre";
      group = "quetre";
      linger = false;
    };
    users.groups.quetre = { };

    services = {
      redis.servers.quetre = {
        enable = true;
        port = 6380;
      };

      anubis.instances.quetre = {
        enable = true;
        settings = {
          BIND = "/run/anubis/anubis-quetre/http";
          METRICS_BIND = "/run/anubis/anubis-quetre/metrics";
          TARGET = "http://localhost:9021";
        };
      };
    };
  };
}
