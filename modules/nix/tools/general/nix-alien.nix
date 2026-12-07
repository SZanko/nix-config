{ inputs
, ...
}:
{

  flake.modules.nixos.nix-alien =
    { pkgs, lib, ... }:
    {

      environment.systemPackages =
        with inputs.nix-alien.packages.${pkgs.stdenv.hostPlatform.system};
        [
          nix-alien
        ]
        ++ (with pkgs; [
          gdb
          nix-ld
          patchelf
        ]);

      programs.nix-ld = {
        enable = true;
        libraries = lib.mkAfter (
          with pkgs;
          [
            # Existing
            SDL2
            fontconfig
            icu
            stdenv.cc.cc.lib

            # Chromium / GTK
            glib
            gtk3
            atk
            at-spi2-atk
            at-spi2-core
            pango
            cairo
            gdk-pixbuf
            harfbuzz
            freetype

            # NSS / networking
            nss
            nspr
            dbus
            cups
            expat

            # X11
            libx11
            libxcomposite
            libxdamage
            libxext
            libxfixes
            libxrandr
            libxcb
            libxscrnsaver
            libxkbcommon

            # Graphics
            libgbm
            libdrm
            libGL
            mesa

            # System
            udev
            alsa-lib
            systemd
          ]
        );
      };
    };
}
