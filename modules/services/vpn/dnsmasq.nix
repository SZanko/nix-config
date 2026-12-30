{
  # DNS for VPN clients: resolves *.szanko.xyz to the VPN address, forwards the rest to Quad9
  # (ported from ~/nixos modules/services/dnsmasq.nix)
  flake.modules.nixos.dnsmasq = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.dig ];

    services.dnsmasq = {
      enable = true;
      settings = {
        bind-interfaces = true;
        listen-address = [ "1:c:bad:c0de::1" ];
        no-resolv = true;
        domain = "szanko.xyz";
        address = [
          "/szanko.xyz/1:c:bad:c0de::1" # apex
          "/.szanko.xyz/1:c:bad:c0de::1" # wildcard subdomains
        ];
        server = [
          "9.9.9.9"
          "149.112.112.112"
          "2620:fe::fe"
          "2620:fe::9"
        ];
      };
    };
  };
}
