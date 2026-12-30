{ inputs
, ... 
}:
{
  flake.modules.nixos.vpsfree = { lib, ... }: {
    imports = with inputs.self.modules.nixos; [
      vpsadminos
      system-server
      german
      caddy
      quetre
      breezewiki
      libremdb
      healthcheck
      ntp
      wireguard-server
      rosenpass-server
      dnsmasq
      anubis
      fail2ban
      mosh
      postgresql
      lldap
      pocket-id
    ];

    # Encrypted secrets file from the `secrets` flake input (copy ~/nixos/secrets/secrets.yaml there)
    sops = {
      defaultSopsFile = "${inputs.secrets}/secrets.yaml";
      defaultSopsFormat = "yaml";
      age.keyFile = "/root/.config/sops/age/keys.txt";
    };

    services.caddy.configFile = ./Caddyfile;

    # The VPS was installed on 24.05; keep it so stateful services (e.g. the
    # PostgreSQL major version on /mnt/export2076) are not silently upgraded.
    system.stateVersion = lib.mkForce "24.05";

    networking.firewall.allowedTCPPorts = [
      80
      443
    ];

    time.timeZone = lib.mkDefault "Europe/Vienna";


    networking = {
      hostName = "vpsfree";
    };

    systemd.settings.Manager = {
      DefaultTimeoutStartSec="900s";
    };

    # List services that you want to enable:
    users.users.root.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICbMQFo6T0D+4tdmnY0aAx6lOU99sFSBhy6jbIycU3yr szanko@protonmail.com"
    ];

    fileSystems."/mnt/export2076" = {
      device = "172.16.130.54:/nas/5940";
      fsType = "nfs";
      options = [ 
        "defaults"
        #"nofail" 
        "hard"
        "rw"
        "timeo=600"
        "retrans=2"
        "fg"
        "rsize=8192"
        "wsize=8192"
        "noatime"
        #"acregmin=0"
        #"acregmax=0"
        #"acdirmin=0"
        #"acdirmax=0"
      ];
    };

  };
}
