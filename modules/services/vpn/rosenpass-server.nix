{
  # Post-quantum WireGuard (rosenpass) server on rosenpass0
  # (ported from ~/nixos modules/services/rosenpass-server.nix)
  # Keys are read at runtime from /var/secrets/{wg,rp}/ (not in the store).
  # TODO: move the keys into sops.
  flake.modules.nixos.rosenpass-server = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      rosenpass
      wireguard-tools
    ];

    systemd.network = {
      networks."rosenpass" = {
        matchConfig.Name = "rosenpass0";
        networkConfig = {
          IPv4Forwarding = true;
          IPv6Forwarding = true;
          DNS = "1:c:bad:c0de::1";
        };
        address = [ "1:c:bad:c0de::1/64" ];
      };
      netdevs."10-rosenpass0" = {
        netdevConfig = {
          Kind = "wireguard";
          Name = "rosenpass0";
        };
        wireguardConfig.PrivateKeyFile = "/var/secrets/wg/wgsk";
        wireguardConfig.ListenPort = 10000;
        wireguardPeers = [
          {
            AllowedIPs = [ "::/0" ];
            PublicKey = "9eFplJUlIxWXTjG7MjzyKHDKxFZWRgZobSuTRQYxWHo=";
          }
        ];
      };
    };

    services.rosenpass = {
      enable = true;
      defaultDevice = "rosenpass0";
      settings = {
        verbosity = "Verbose";
        public_key = "/var/secrets/rp/pqpk";
        secret_key = "/var/secrets/rp/pqsk";
        listen = [ "[::]:9999" ];
        peers = [
          {
            public_key = "/var/secrets/rp/desktop_key.pqpk";
            peer = "9eFplJUlIxWXTjG7MjzyKHDKxFZWRgZobSuTRQYxWHo=";
          }
        ];
      };
    };

    networking.firewall.allowedUDPPorts = [
      9999 # rosenpass
      10000 # WireGuard
    ];
    networking.firewall.interfaces."rosenpass0".allowedUDPPorts = [ 53 ];
  };
}
