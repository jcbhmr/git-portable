#!/usr/bin/env bash
set -euxo pipefail
script_path=$(realpath "${BASH_SOURCE[0]}")
script_dir=$(dirname "$script_path")
cd "$script_dir"
git_version='2.56.1'
target=$1
[[ -f "git-${git_version}.tar.xz" ]] || curl -LO "https://www.kernel.org/pub/software/scm/git/git-${git_version}.tar.xz"
[[ -d "git-${git_version}" ]] || tar -xJf "git-${git_version}.tar.xz"
cd "git-${git_version}"
rm -rf build

