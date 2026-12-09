#!/bin/sh
# Install NEON//GRID's FreeBSD packages (os/freebsd/packages.txt). Run as your user; uses doas.
# DRY=1 only prints the command.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
run() { if [ "${DRY:-0}" = 1 ]; then echo "  [dry-run] $*"; else "$@"; fi; }
run doas pkg install -y $(grep -v '^#' "$HERE/packages.txt")
