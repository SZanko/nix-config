{ inputs
, ...
}:
{
  flake.modules.nixos.kde = { pkgs, lib, ...}: {

    services = {
      displayManager = {
        #sddm.enable = true;
        #sddm.wayland.enable = true;
        plasma-login-manager.enable = true;
      };
      desktopManager = {
        plasma6.enable = true;
      };
      xserver = {
        enable = true;
        xkb = {
          layout = "at";
          variant = "";
        };
      };
    };



  };


}

