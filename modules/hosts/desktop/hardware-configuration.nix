{ config, lib, pkgs, modulesPath, ... }:

{

  flake.modules.nixos.desktop = {
    nixpkgs.hostPlatform = "x86_64-linux";

    boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "uas" "usbhid" "usb_storage" "sd_mod" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];
  
    fileSystems."/home".neededForBoot = true;

    # The /data and /downloads subvolume roots (see disko.nix) are created
    # owned by root; hand them to the user once they are mounted.
    systemd.tmpfiles.rules = [
      "d /home/stefan/Dokumente/Data 0755 stefan users -"
      "d /home/stefan/Downloads 0755 stefan users -"
    ];

    networking.useDHCP = lib.mkDefault true;
  };
}
