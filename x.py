#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.15"
# dependencies = [
#   "cyclopts",
# ]
# ///
import cyclopts
import enum
import functools
import os
import pathlib
import subprocess
import sys
import typing

class Target(enum.StrEnum):
    X86_64_UNKNOWN_LINUX_MUSL = "x86_64-unknown-linux-musl"
    AARCH64_UNKNOWN_LINUX_MUSL = "aarch64-unknown-linux-musl"

def main(target: Target) -> None:
    subprocess.run(["conan", "create", ".", "--build=missing"], check=True)

cyclopts.run(main)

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

