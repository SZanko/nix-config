{
  # Caps Lock -> Escape (tap) / Ctrl (hold) via interception-tools caps2esc,
  # plus a hwdb remap for the internal AT keyboard
  # (ported from ~/nixos modules/features/remap-caps-to-escape.nix and the laptop host)
  flake.modules.nixos.remap-caps-to-escape = { pkgs, lib, ... }: {
    services.interception-tools =
      let
        itools = pkgs.interception-tools;
        itools-caps = pkgs.interception-tools-plugins.caps2esc;
      in
      {
        enable = true;
        plugins = [ itools-caps ];
        # requires explicit paths: https://github.com/NixOS/nixpkgs/issues/126681
        udevmonConfig = lib.mkDefault ''
          - JOB: "${itools}/bin/intercept -g $DEVNODE | ${itools-caps}/bin/caps2esc -m 1 | ${itools}/bin/uinput -d $DEVNODE"
            DEVICE:
              EVENTS:
                EV_KEY: [KEY_CAPSLOCK, KEY_ESC]
        '';
      };

    services.udev.extraHwdb = ''
      evdev:atkbd:*
        KEYBOARD_KEY_3a=esc
    '';
  };
}
