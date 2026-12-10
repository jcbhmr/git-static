#!/usr/bin/env bash
set -Eeuxo pipefail
IFS=$'\n\t'
script_path=${BASH_SOURCE[0]}
script_dir=$(dirname -- "$script_path")
pushd "$script_dir"
pushd git
meson setup --cross-file ../config-x86_64-linux.ini builddir
meson compile -C builddir
meson install -C builddir --destdir destdir
