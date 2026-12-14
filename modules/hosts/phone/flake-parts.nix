{ inputs
, ...
}:
let
  phone = inputs.self.lib.mkNixOnDroid "aarch64-linux" "phone";
in
{
  # `nix-on-droid switch --flake <repo>#default` uses `default`
  flake.nixOnDroidConfigurations = phone // { default = phone.phone; };
}
