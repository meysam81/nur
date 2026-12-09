{
  description = "Prebuilt release binaries of meysam81's tools";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;
      # nixpkgs throws for a system it has dropped (x86_64-darwin since 26.11);
      # skip those so `nix flake show` keeps working.
      systems = lib.filterAttrs (
        _: pkgs: (builtins.tryEval pkgs.stdenvNoCC.name).success
      ) nixpkgs.legacyPackages;
    in
    {
      # `nix run github:meysam81/nur#<name>`: for each system, the packages
      # that ship a binary for it.
      packages = builtins.mapAttrs (
        system: pkgs:
        lib.filterAttrs (_: pkg: builtins.elem system pkg.meta.platforms) (
          import ./default.nix { inherit pkgs; }
        )
      ) systems;
    };
}
