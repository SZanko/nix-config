{ inputs
, ...
}:
{
  # Pocket ID OIDC provider backed by LLDAP (ported from ~/nixos modules/services/pocket_id.nix)
  # Needs sops secrets pocket-id/maxmind and pocket-id/encryption_key.
  flake.modules.nixos.pocket-id = { config, ... }: {
    imports = with inputs.self.modules.nixos; [
      lldap
    ];

    sops = {
      secrets = {
        "pocket-id/maxmind" = { };
        "pocket-id/encryption_key" = { };
      };
      templates."pocket-id_env".content = ''
        MAXMIND_LICENSE_KEY=${config.sops.placeholder."pocket-id/maxmind"}
        ENCRYPTION_KEY=${config.sops.placeholder."pocket-id/encryption_key"}
      '';
    };

    services.pocket-id = {
      enable = true;
      environmentFile = config.sops.templates."pocket-id_env".path;
      settings = {
        TRUST_PROXY = true;
        APP_URL = "https://pocket.szanko.xyz"; # public URL (pocket-id v1 replaced PUBLIC_APP_URL)
        PORT = 1411;
        LDAP_ENABLED = true;
        LDAP_URL = "localhost:3890";
        LDAP_BASE = "dc=szanko,dc=xyz";
      };
    };
  };
}
