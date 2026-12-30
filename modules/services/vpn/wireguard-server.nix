{
  # WireGuard server on wg0 via systemd-networkd
  # (ported from ~/nixos modules/services/wireguard-server.nix)
  # The private key is read at runtime from /var/secrets/wg/wgsk (not in the store).
  # TODO: move the key into sops (sops.secrets."wireguard/wgsk" with owner systemd-network).
  flake.modules.nixos.wireguard-server = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.wireguard-tools ];

    networking.firewall.allowedUDPPorts = [ 51820 ];
    networking.useNetworkd = true;
    systemd.network = {
      enable = true;
      netdevs."50-wg0" = {
        netdevConfig = {
          Kind = "wireguard";
          Name = "wg0";
          MTUBytes = "1300";
        };
        wireguardConfig = {
          PrivateKeyFile = "/var/secrets/wg/wgsk";
          ListenPort = 51820;
          RouteTable = "main";
        };
        wireguardPeers = [
          {
            PublicKey = "9eFplJUlIxWXTjG7MjzyKHDKxFZWRgZobSuTRQYxWHo=";
            AllowedIPs = [ "10.100.0.2" ];
          }
        ];
      };
      networks.wg0 = {
        matchConfig.Name = "wg0";
        address = [ "10.100.0.1/24" ];
        networkConfig = {
          IPMasquerade = "ipv4";
          IPv4Forwarding = "yes";
          IPv6Forwarding = "yes";
        };
      };
    };
  };
}
