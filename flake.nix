{
  description = "Erik's personal Niri dots flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    awww.url = "git+https://codeberg.org/LGFae/awww";
    awww.inputs.nixpkgs.follows = "nixpkgs";
    wallpapers.url = "git+ssh://git@github.com/iErik/Wallpapers";
    wallpapers.inputs.nixpkgs.follows = "nixpkgs";
    wallpapers.inputs.awww.follows = "awww";
  };

  outputs = { self, nixpkgs, awww, wallpapers }: {
    homeManagerModules = {
      default = self.homeManagerModules.dots;
      dots = import ./nix/default.nix self wallpapers;
    };
  };
}
