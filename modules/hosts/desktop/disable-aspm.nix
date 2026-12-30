{
  # Desktop-specific: disable PCIe ASPM on device 06:00.0 at boot
  # (ported from ~/nixos modules/features/disable-aspm.nix)
  flake.modules.nixos.desktop = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.pciutils ];

    systemd.services.disable-aspm = {
      description = "Disable ASPM on PCI device 06:00.0";
      after = [ "local-fs.target" ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${pkgs.pciutils}/bin/setpci -s 06:00.0 0x50.B=0x40";
        RemainAfterExit = true;
      };
    };
  };
}
