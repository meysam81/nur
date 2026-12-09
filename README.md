# nur

Prebuilt release binaries of my tools, packaged for Nix. Each package under
`pkgs/` is written by [GoReleaser](https://goreleaser.com) when its project
cuts a release, and downloads the same archive the GitHub release ships.

```sh
# list what is available for your system
nix flake show github:meysam81/nur

# run one without installing it
nix run github:meysam81/nur#<name>
```

Without flakes:

```nix
let
  nur = import (builtins.fetchTarball "https://github.com/meysam81/nur/archive/main.tar.gz") { };
in
nur.<name>
```

Homebrew users: the same tools are in [meysam81/homebrew-tap](https://github.com/meysam81/homebrew-tap).
