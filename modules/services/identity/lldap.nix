{
  # LLDAP directory (ported from ~/nixos modules/services/lldap.nix)
  # Needs sops secrets lldap/admin_passwd, lldap/jwt_secret, lldap/key_seed.
  flake.modules.nixos.lldap = { config, pkgs, ... }: {
    sops = {
      secrets = {
        "lldap/admin_passwd" = { };
        "lldap/jwt_secret" = { };
        "lldap/key_seed" = { };
      };
      templates = {
        "lldap-env".content = ''
          LLDAP_LDAP_USER_PASS=${config.sops.placeholder."lldap/admin_passwd"}
          LLDAP_JWT_SECRET=${config.sops.placeholder."lldap/jwt_secret"}
          LLDAP_KEY_SEED=${config.sops.placeholder."lldap/key_seed"}
        '';
        "ldap_user_pass_file".content = ''
          ${config.sops.placeholder."lldap/admin_passwd"}
        '';
      };
    };

    environment.systemPackages = [ pkgs.lldap-cli ];

    services.lldap = {
      enable = true;
      environmentFile = config.sops.templates."lldap-env".path;
      settings = {
        ldap_user_email = "admin@szanko.xyz";
        ldap_user_dn = "admin";
        ldap_port = 3890;
        ldap_host = "::";
        ldap_base_dn = "dc=szanko,dc=xyz";
        ldap_user_pass_file = config.sops.templates."ldap_user_pass_file".path;
        database_url = "sqlite://./users.db?mode=rwc";
        http_url = "https://ldap.szanko.xyz";
        http_port = 17170;
        http_host = "::";
      };
    };
  };
}
