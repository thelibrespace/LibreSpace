#!/usr/bin/env bash
# Adds a package to your rootfs.

: "${LIBRESPACE_ROOT:=librespace}"

if [[ -z "$1" ]]; then
    echo "Usage:"
    echo "$0 <package.tar.xz>"
    echo "or LIBRESPACE_ROOT=<path_to_root> $0 <package.tar.xz>"
    exit 1
fi

tar --zstd -xf "$1" -C "$LIBRESPACE_ROOT"
