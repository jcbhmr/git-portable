# Portable Git for Linux & friends

<div align=center>
<table><td>

```sh

```

</table>
</div>

## Installation

![tar](https://img.shields.io/badge/tar-A42E2B?style=for-the-badge&logo=GNU&logoColor=FFFFFF)

```sh
version="2.56.1"
# FIXME: Choose a target for your system
target="x86_64-unknown-linux-gnu"
curl -Lo git.tar.gz "https://{TODO}/v${version}/git-v${version}-${target}.tar.gz"
tar -xzf git.tar.gz --strip-components=1
./bin/git --help
```

Supported systems:

- Linux x86-64
- Linux AArch64
- macOS AArch64

## Usage

![Linux](https://img.shields.io/badge/Linux-222222?style=for-the-badge&logo=Linux&logoColor=FCC624)
![macOS](https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=macOS&logoColor=FFFFFF)

Works just like a normal Git installation.

```sh
git --help
```

Note: Some features that require Perl and Python are disabled.

## Development

![Meson](https://img.shields.io/badge/Meson-3776AB?style=for-the-badge)
![Zig](https://img.shields.io/badge/Zig-222222?style=for-the-badge&logo=Zig&logoColor=F7A41D)
![LLVM](https://img.shields.io/badge/LLVM-262D3A?style=for-the-badge&logo=LLVM&logoColor=FFFFFF)
![Rust](https://img.shields.io/badge/Rust-000000?style=for-the-badge&logo=Rust&logoColor=FFFFFF)

### Notes

**[`git` package in NixOS nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gi/git/package.nix)**

- Fetches from `https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz`
- Uses Autotools `./configure` & `make` build workflow
- Has `git-with-svn` and `git-minimal` variants
- `git-minimal` `make` flags (cross compiling): `prefix`, `ZLIB_NG=1`, `NO_PERL=1`, `NO_PYTHON=1`, `NO_GETTEXT=1`, 
- Uses zlib-ng instead of zlib
- Default features: `svn
- `svnSupport` defaults to `false`
- `perlSupport` defaults to `true` only if building for native platform
- `guiSupport` defaults to `false`
- `pythonSupport` defaults to `true`
- `withpcre2` defaults to `true`
- `sendEmailSupport` defaults to `perlSupport`
- `withLibsecret` defaults to `false`


**[`git` package in Alpine aports](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/main/git/APKBUILD)**

- Fetches from `https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz`
- 

- `git` package in Homebrew: https://github.com/Homebrew/homebrew-core/blob/main/Formula/g/git.rb


