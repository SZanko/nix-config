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

    environment.packages = [
    ];

    # Read the changelog before changing this value
    system.stateVersion = "24.05";
  };
}
