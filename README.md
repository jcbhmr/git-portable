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

![Nix](https://img.shields.io/badge/Nix-5277C3?style=for-the-badge&logo=NixOS&logoColor=FFFFFF)
![Meson](https://img.shields.io/badge/Meson-3776AB?style=for-the-badge)
