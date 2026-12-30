{
  # Daily ping to healthchecks.io so a dead host raises an alert
  # (ported from ~/nixos modules/services/healthcheck.nix)
  # The ping URL contains the check's secret UUID, so it is read from the sops secret
  # `healthcheck/url` (e.g. https://hc-ping.com/<uuid>) instead of living in the repo.
  flake.modules.nixos.healthcheck = { config, pkgs, ... }: {
    sops.secrets."healthcheck/url" = { };

    systemd.timers."ping-healthcheck" = {
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnCalendar = "daily";
        Persistent = true;
        Unit = "ping-healthcheck.service";
      };
    };

    systemd.services."ping-healthcheck" = {
      script = ''
        set -eu
        ${pkgs.curl}/bin/curl -fsS -m 10 --retry 5 -o /dev/null "$(cat ${config.sops.secrets."healthcheck/url".path})"
      '';
      serviceConfig = {
        Type = "oneshot";
        User = "root";
      };
    };
  };
}
