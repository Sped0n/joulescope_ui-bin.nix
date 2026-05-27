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

For `x86_64-linux`, you can optionally use this cache:

```sh
nix build github:Sped0n/joulescope_ui-bin.nix#joulescope_ui-bin \
  --option extra-substituters https://nix-cache.sped0n.com/nix-cache \
  --option extra-trusted-public-keys nix-cache.sped0n.com-1:2QjPOhbTs8xHYPpe0tuGIQQ+DFmEZMv05UAfHzU9Crg=
```
