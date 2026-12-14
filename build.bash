#!/usr/bin/env bash
set -Eeuxo pipefail
IFS=$'\n\t'
script_path=${BASH_SOURCE[0]}
script_dir=$(dirname -- "$script_path")
pushd "$script_dir"
pushd git
meson setup --cross-file ../linux-x86_64.ini builddir
meson compile -C build
meson install -C build --destdir ../dest
