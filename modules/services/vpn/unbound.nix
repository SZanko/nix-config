{
  # Unbound for VPN clients, alternative to the dnsmasq module
  # (ported from ~/nixos modules/services/unbound.nix; not enabled on any host).
  flake.modules.nixos.unbound = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.dig ];
    services.unbound = {
      enable = true;
      package = pkgs.unbound-with-systemd;
      resolveLocalQueries = true;
      enableRootTrustAnchor = true;
      settings = {
        server = {
          interface = [ "1:c:bad:c0de::1" ];
          access-control = [
            "1:c:bad:c0de::/64 allow"
            "0.0.0.0/0 refuse"
          ];
          local-zone = [ "\"szanko.xyz.\" transparent" ];
          local-data = [
            "\"szanko.xyz. IN AAAA 1:c:bad:c0de::1\""
            "\"*.szanko.xyz. IN AAAA 1:c:bad:c0de::1\""
          ];
        };
        forward-zone = [
          {
            name = ".";
            forward-addr = [ "9.9.9.9" "9.9.9.10" "1.1.1.1" "8.8.8.8" ];
          }
        ];
      };
    };
  };
}
