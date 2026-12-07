# joulescope_ui-bin.nix

Standalone Linux-only flake for the Joulescope UI PyInstaller binary bundle.

## Packages

- `joulescope_ui-bin`: PyInstaller Joulescope UI bundle

## Usage

Build examples:

```sh
nix build .#joulescope_ui-bin
```

Run examples:

```sh
nix run github:Sped0n/joulescope_ui-bin.nix#joulescope_ui-bin
```

Shell examples:

```sh
nix shell github:Sped0n/joulescope_ui-bin.nix#joulescope_ui-bin
```

`nix-direnv` example:

```sh
use flake github:Sped0n/joulescope_ui-bin.nix#joulescope_ui-bin
```

Flake example:

```nix
inputs.joulescope_ui-bin.url = "github:Sped0n/joulescope_ui-bin.nix";

home.packages = [
  inputs.joulescope_ui-bin.packages.${pkgs.system}."joulescope_ui-bin"
];
```

Enable non-root USB access on NixOS:

```nix
services.udev.packages = [ inputs.joulescope_ui-bin.packages.${pkgs.system}."joulescope_ui-bin" ];
```

## Binary Cache

Cache URL: <https://niche.sped0n.com>

Public signing key:

```text
niche.sped0n.com-2:wrRwxgkQxFtFAklOqLo6NI43FNcx0k2JvZ5mY2CMWl4=
```
