#!/usr/bin/env bash
set -euxo pipefail

sudo apt-get update

# Install LLVM
sudo bash -c \"$(wget -O - https://apt.llvm.org/llvm.sh)\" bash 23

# Install uv
curl -LsSf https://astral.sh/uv/install.sh | sh

# Install Conan
uv tool install conan

# Install Meson
uv tool install meson

# Install CMake
uv tool install cmake

sudo rm -rf /var/lib/apt/lists/*
