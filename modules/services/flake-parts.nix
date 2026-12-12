{ inputs
, ...
}:
{

  flake-file.inputs = {
    redlib = {
      url = "github:Nachtalb/redlib";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };
}


