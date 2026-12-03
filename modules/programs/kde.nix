{ inputs
, ...
}:
{
  flake.modules.nixos.kde = { pkgs, lib, ...}: {
    #home-manager.sharedModules = [
    #  inputs.self.modules.homeManager.gnome
    #];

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


  #flake.modules.homeManager.gnome = {
  #  dconf.settings = {
  #    "org/gnome/desktop/interface" = {
  #      enable-hot-corners = true;
  #    };
  #    "org/nemo/preferences" = {
  #      confirm-move-to-trash = true;
  #    };
  #  };
  #};
}

