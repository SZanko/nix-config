{ inputs
, ...
}:
{
  flake.modules.nixos.cosmic = { pkgs, lib, ...}: {

    services = {
      system76-scheduler.enable = true;
      displayManager = {
        cosmic-greeter.enable = true;
        cosmic-greeter.package = pkgs.unstable.cosmic-greeter;
      };
      desktopManager.cosmic = {
        enable = true;
        xwayland.enable = true;
      };
      xserver = {
        enable = true;
        xkb = {
          layout = "at";
          variant = "";
        };
      };
    };

    environment = {
      sessionVariables.COSMIC_DATA_CONTROL_ENABLED = 1;
    };

  };
}

