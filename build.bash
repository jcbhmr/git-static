#!/usr/bin/env bash
set -Eeuxo pipefail
IFS=$'\n\t'
script_path=${BASH_SOURCE[0]}
script_dir=$(dirname -- "$script_path")

main() {
  nix-build -E '
    let
      pkgs = import <nixpkgs> {};
    in
    pkgs.pkgsCross.'"$THING"'.pkgsStatic.git.overrideAttrs (old: {
      makeFlags = (old.makeFlags or []) ++ [ "RUNTIME_PREFIX=YesPlease" ];
    })
  '
}

main "$@"; exit $?
