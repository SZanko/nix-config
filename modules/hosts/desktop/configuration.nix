{ inputs
, ...
}:
{
  flake.modules.nixos.desktop = { pkgs, config, ... }: {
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
      ollama
      ollama-webui
      mpv
      lsp
      ccache
      autoupgrade
    ];

    boot = {
      kernelParams = [ "psci_aspm=off" ];
      # out-of-tree driver for the Realtek RTL88x2BU USB wifi adapter
      extraModulePackages = with config.boot.kernelPackages; [ rtl88x2bu ];
      kernel.sysctl."user.max_user_namespaces" = 15000;
    };

    # Expo / React Native dev server ports
    networking.firewall.allowedTCPPorts = [ 19000 19001 19002 8081 ];

    # mosh client only; the server side lives in the `mosh` module
    programs.mosh = {
      enable = true;
      openFirewall = false;
    };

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
