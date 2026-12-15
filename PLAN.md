**GOAL:** `git-{version}-{target}.tar.gz` for v2.56.1 on Linux, macOS, FreeBSD, NetBSD, and OpenBSD on x86-64 and AArch64.

## Package Git for Nix using Meson instead of Make

Resources:

- https://nix.dev/tutorials/packaging-existing-software.html#your-first-package
- https://unix.stackexchange.com/questions/717168/how-to-package-my-software-in-nix-or-write-my-own-package-derivation-for-nixpkgs
- Legacy Make-based Git package: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gi/git/package.nix
- Example Meson-based package: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/pragtical/package.nix

Create custom package that builds Git similar to Make-based `git` package, but using Git's new Meson build system instead.

## Build Git for all targets using the Meson build system

Now should be able to configure an environment to cross compile Git using Meson to that desired target platform using the Git Meson Nix package. This means **not** using `/nix/store` for dynamic library lookups.

Building Git to be portable will require disabling Perl, Python, and gettext. It will also require `-Druntime_prefix=true` to be set. Use invalid `--prefix` paths such as `/invalid` so that any tool that uses the prefix to resolve something will fail quickly and alert the develop to fix it.

## Package each target into a tarball

Want `git-{version}-{target}.tar.gz` to be the outputs.
