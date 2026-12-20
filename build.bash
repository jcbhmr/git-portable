#!/usr/bin/env -S nix shell nixpkgs#bash nixpkgs#meson nixpkgs#zig nixpkgs#rustup nixpkgs#curl nixpkgs#expat nixpkgs#iconv nixpkgs#pcre2 nixpkgs#openssl nixpkgs#zlib-ng nixpkgs#pkg-config -c bash
set -euxo pipefail
script_path=$(realpath "${BASH_SOURCE[0]}")
script_dir=$(dirname "$script_path")

main() {
    cd "$script_dir"
    rustup toolchain install --profile=minimal stable
    rustup target add \
        x86_64-unknown-linux-gnu \
        x86_64-unknown-linux-musl \
        aarch64-unknown-linux-gnu \
        aarch64-unknown-linux-musl \
        aarch64-apple-darwin
    local targets=(
        x86_64-linux-gnu
        # x86_64-linux-musl
        # aarch64-linux-gnu
        # aarch64-linux-musl
        # aarch64-macos
    )
    for t in "${targets[@]}"; do
        (
            cd git
            git reset --hard
            git clean -fxd
            git apply ../*.patch
            meson setup \
                --cross-file "../cross/$t.ini" \
                --cross-file ../options.ini \
                "build/$t"
            meson compile -C "build/$t"
            meson install -C "build/$t" --dest-dir dest
        )
    done
}

main "$@"; exit
