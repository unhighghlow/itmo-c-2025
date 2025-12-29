{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: let
    pkgs = import nixpkgs { system = "x86_64-linux"; };
  in {
    devShells."x86_64-linux".default = pkgs.mkShell {
      nativeBuildInputs = with pkgs; [
        wineWow64Packages.waylandFull
        wineWowPackages.waylandFull
        pkgsCross.mingwW64.gcc
        pkgsCross.mingwW64.clang
        clang
        gcc
      ];
    };
  };
}
