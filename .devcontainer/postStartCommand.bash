#!/usr/bin/env bash
set -euxo pipefail

# Install uv
curl -LsSf https://astral.sh/uv/install.sh | sh

# Install Zig
curl -Lo ~/zig.tar.xz https://ziglang.org/download/0.17.1/zig-x86_64-linux-0.17.1.tar.xz
mkdir -p ~/.local/share/zig
tar -xJf ~/zig.tar.xz -C ~/.local/share/zig --strip-components=1
mkdir -p ~/.local/bin
ln -s ~/.local/share/zig/zig ~/.local/bin/zig

# Install Ninja
sudo apt-get update
sudo apt-get install -y ninja-build

# Install Meson
uv tool install meson
