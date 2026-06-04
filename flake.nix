{
  description = "Joulescope UI binary Nix package";

  inputs.nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    let
      perSystem = forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          pymonocypher = pkgs.callPackage ./packages/wheels/pymonocypher.nix { };
          pyjls = pkgs.callPackage ./packages/wheels/pyjls.nix { };
          pyjoulescope_driver = pkgs.callPackage ./packages/wheels/pyjoulescope_driver.nix { };
          pyside6-qtads = pkgs.callPackage ./packages/wheels/pyside6-qtads.nix { };
          joulescope = pkgs.callPackage ./packages/wheels/joulescope.nix {
            inherit
              pyjls
              pyjoulescope_driver
              pymonocypher
              ;
          };
          joulescope-ui-python = pkgs.callPackage ./packages/wheels/joulescope_ui.nix {
            inherit
              joulescope
              pyjls
              pyjoulescope_driver
              pyside6-qtads
              ;
          };
          joulescopeUiBin = pkgs.callPackage ./packages/joulescope_ui-bin.nix {
            inherit
              joulescope
              joulescope-ui-python
              pyjls
              pyjoulescope_driver
              pyside6-qtads
              ;
          };
          packages = {
            joulescope_ui-bin = joulescopeUiBin;
          };
          mkPackageShell =
            package:
            pkgs.mkShell {
              packages = [ package ];
            };
        in
        {
          inherit packages;
          devShells = {
            joulescope_ui-bin = mkPackageShell packages.joulescope_ui-bin;
          };
        }
      );
    in
    {
      packages = forAllSystems (system: perSystem.${system}.packages);
      devShells = forAllSystems (system: perSystem.${system}.devShells);
    };
}
