{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShell = pkgs.mkShellNoCC {
        packages = with pkgs; [
          gnumake
          ninja
          zig
          curl
          openssl
          zlib-ng
          expat
          perl
          python3
          gettext
          gnugrep
          gnused
          gawk
          coreutils
          openssh
          pcre2
          libiconv
          pkg-config
          glib
          libsecret
          gzip
          sysctl
          cargo
          rustc
        ];
      };
    });
}
