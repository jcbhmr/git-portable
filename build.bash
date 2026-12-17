#!/usr/bin/env bash
set -euxo pipefail
script_path=${BASH_SOURCE[0]}
script_dir=$(dirname "$script_path")

build() (
    local cross_path="$(readlink -f "$1")"
    local name=$(basename "$cross_path" .ini)
    cd git
    local build_dir="build/$name"
    rm -rf "$build_dir"
    mkdir -p "$build_dir"
    meson setup --cross-file "$cross_path" "$build_dir"
    meson compile -C "$build_dir"
    meson install -C "$build_dir" --dest-dir "../dest/$name"
)

main() {
    cd "$script_dir"
    rustup toolchain install --profile=minimal stable
    rustup target add \
        x86_64-unknown-linux-musl \
        aarch64-unknown-linux-musl \
        aarch64-apple-darwin
    local targets=(
        x86_64-linux
        # aarch64-linux
        # aarch64-macos
    )
    cd git
    for t in "${targets[@]}"; do
        meson setup \
            --cross-file "$script_dir/cross/base.ini" \
            --cross-file "$script_dir/cross/$t.ini" \
            "build/$t"
        meson compile -C "build/$t"
        meson install -C "build/$t" --dest-dir dest
    done
}

main "$@"; exit
