{ inputs
, ...
}:
{
  flake.modules.nixos.desktop = { pkgs, ... }: {
    imports = with inputs.self.modules.nixos; [
      system-desktop
      systemd-boot
      systemd-resolved-nextdns
      bluetooth
      nvidia-closed
      gaming
      multimedia
      redlib
      ipfs
      #neo4j-dev
      german
      phantom-service
      #radicle
      esp-idf
      #logitech
      llm
      #kde
      #cosmic
      gnome
    ];

    # Enable networking
    networking = {
      networkmanager.enable = true;
      hostName = "stefan-pc"; # Define your hostname.
    };

    time.timeZone = "Europe/Stockholm";


    environment = {
      etc = {
        "modprobe.d/iwlwifi.conf".text = ''
      options iwlwifi 11n_disable=1
        '';
      };
      sessionVariables = {
        QT_QPA_PLATFORM = "wayland";
      };

      systemPackages =  [
        pkgs.nur.repos.szanko.samloader
        #pkgs.unstable.snx-rs
        pkgs.unstable.nixpkgs-review
      ];
    };


  };
}
