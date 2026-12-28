#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.15"
# dependencies = [
#   "typer",
# ]
# ///
import enum
import functools
import os
import pathlib
import subprocess
import sys
import typer
import typing

app = typer.Typer()

class Target(enum.StrEnum):
    X86_64_UNKNOWN_LINUX_MUSL = "x86_64-unknown-linux-musl"

@app.command()
def build(target: Target = Target.X86_64_UNKNOWN_LINUX_MUSL) -> None:
    print(target)
    subprocess.run(["conan", "--version"], check=True)

if __name__ == "main":
    app()

# apt_pkgs=(
#     libz-dev
#     gettext
#     libpcre3-dev
#     libcurl4-gnutls-dev
#     libexpat1-dev
#     subversion
#     libsvn-perl
#     libyaml-perl
#     tcl
#     python3
#     libhttp-date-perl
#     libtime-parsedate-perl
#     libcgi-pm-perl
#     liberror-perl
#     libmailtools-perl
#     cvs
#     cvsps
#     libdbd-sqlite3-perl
#     unzip
#     libio-pty-perl
#     'debhelper-compat=10'
#     'dh-exec>=0.7'
#     dh-apache2
#     'dpkg-dev>=1.16.2~'
#     'asciidoc>=8.6.10'
#     xmlto
#     docbook-xsl
# )
# sudo apt-get install -y "${apt_pkgs[@]}"

