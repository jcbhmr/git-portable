# Portable Git for Linux & more

## Installation

```sh
version="2.56.1"; target="x86_64-unknown-linux-musl"
curl -Lo git.tar.gz "https://github.com/jcbhmr/portablegit/releases/v$version/portablegit-v$version-$target.tar.gz"
rm -rf ~/.local/share/git
mkdir -p ~/.local/share/git
tar -xzf git.tar.gz -C ~/.local/share/git
ln -s ~/.local/share/git/bin/git ~/.local/bin/git
```

## Usage

```sh
git --help
```
