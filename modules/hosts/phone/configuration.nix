{ inputs
, ...
}:
{
  # Android phone (stefan-handy) running nix-on-droid

  flake.modules.nixOnDroid.phone = { pkgs, ... }: {
    imports = with inputs.self.modules.nixOnDroid; [
      system-phone
    ];

    time.timeZone = "Europe/Stockholm";

    # Android app uid/gid of nix-on-droid (`id -u` / `id -g` on the phone).
    # Set explicitly, otherwise nix-on-droid builds a derivation at eval time to detect them.
    user = {
      uid = 10357;
      gid = 10357;
    };

    environment.packages = [
    ];

    # Read the changelog before changing this value
    system.stateVersion = "24.05";
  };
}
