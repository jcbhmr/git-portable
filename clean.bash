#!/usr/bin/env bash
set -Eeuxo pipefail
IFS=$'\n\t'
script_path=${BASH_SOURCE[0]}
script_dir=$(dirname -- "$script_path")
pushd "$script_dir"
pushd git
rm -rf builddir destdir
