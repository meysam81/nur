# NUR entry point: every directory under pkgs/ is one package. GoReleaser
# writes pkgs/<name>/default.nix on each release of that project.
{
  pkgs ? import <nixpkgs> { },
}:
let
  inherit (pkgs) lib;
  dirs = lib.filterAttrs (_: type: type == "directory") (
    lib.optionalAttrs (builtins.pathExists ./pkgs) (builtins.readDir ./pkgs)
  );
in
lib.mapAttrs (name: _: pkgs.callPackage (./pkgs + "/${name}") { }) dirs
