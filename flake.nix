{
  description = "A gamescope wrapper that automatically sets the gamescope arguments and environment variables based on for your display settings.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { nixpkgs, self, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forEachSystem = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forEachSystem (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = self.packages.${system}.gamedownsights;
          gamedownsights = pkgs.callPackage ./package.nix { };
        }
      );

      # Overlay to add this flake's packages to nixpkgs.
      overlays = {
        default = (
          final: prev:
          let
            system = prev.stdenv.hostPlatform.system;
          in
          {
            gamedownsights = self.outputs.packages.${system}.gamedownsights;
          }
        );
      };

    };
}
