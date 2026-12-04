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
          # Joulescope UI requires a newer release than nixpkgs currently packages.
          pyside6-qtads = pkgs.python3Packages.pyside6-qtads.overridePythonAttrs (old: rec {
            version = "5.0.0.2";
            src = old.src.override {
              tag = "v${version}";
              hash = "sha256-UtNCSXwIbpkb4Pv0vf1XAEvNPKFJukUpZoc6aKjMkd0=";
            };
          });
          joulescope = pkgs.callPackage ./packages/wheels/joulescope.nix {
            inherit
              pyjls
              pyjoulescope_driver
              pymonocypher
              ;
          };
          joulescope_event_analyzer = pkgs.callPackage ./packages/wheels/joulescope_event_analyzer.nix {
            inherit pyjls;
          };
          joulescope-ui-python = pkgs.callPackage ./packages/wheels/joulescope_ui.nix {
            inherit
              joulescope
              joulescope_event_analyzer
              pyjls
              pyjoulescope_driver
              pyside6-qtads
              ;
          };
          joulescopeUiBin = pkgs.callPackage ./packages/joulescope_ui-bin.nix {
            inherit joulescope-ui-python;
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
