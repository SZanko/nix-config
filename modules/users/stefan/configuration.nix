{ inputs
, self
, ...
}:

let
  username = "stefan";
in
  {
  flake.modules.nixos."${username}" =
    { lib
    , config
    , pkgs
    , ...
    }:
    {

      imports = with inputs.self.modules.nixos; [
        # developmentEnvironment
        frontend
        java
        containers
        containers-desktop
        vmSetup
        vmSetup-desktop
      ];

      users.users."${username}" = {
        isNormalUser = true;
        shell = pkgs.zsh;
        description = "Stefan Zanko";
        extraGroups = [ 
          "networkmanager" 
          "wheel" 
          "podman" 
          "docker" 
          "kvm" 
          "adbusers" 
          "libvirtd" 
          "gamemode" 
          "dialout"
          "tss"
          "uucp"
          "plugdev"
          config.services.kubo.group
        ];

        openssh.authorizedKeys.keys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIFiiQSjkPN2f2IqXAGgQdpJBHITEmw7txarc3ixHJI2 nix-on-droid@localhost"
        ];

        packages = [

        ];
      };
      programs = {
        gnupg.agent = {
          enable = true;
          enableSSHSupport = true;
          enableBrowserSocket = true;
        };
      };
    };
}
