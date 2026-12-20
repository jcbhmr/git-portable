#!/usr/bin/env bash
set -euxo pipefail
script_path=$(realpath "${BASH_SOURCE[0]}")
script_dir=$(dirname "$script_path")
cd "$script_dir"
git submodule update --init --recursive
cd git
git apply ../*.patch
