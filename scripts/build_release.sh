#!/bin/bash
# Build the release downloads from the committed tree (git archive, so nothing
# local or untracked ends up in them):
#   dist/dictate-linux.tar.gz   extract, then ./scripts/install.sh
#   dist/dictate-windows.zip    extract, then double-click install.cmd
#   dist/SHA256SUMS
set -e
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
VERSION="$(python3 src/version.py)"
PREFIX="dictate-${VERSION}/"
mkdir -p dist
rm -f dist/dictate-linux.tar.gz dist/dictate-windows.zip dist/SHA256SUMS
git archive --format=tar.gz --prefix="$PREFIX" -o dist/dictate-linux.tar.gz HEAD
git archive --format=zip --prefix="$PREFIX" -o dist/dictate-windows.zip HEAD
(cd dist && sha256sum dictate-linux.tar.gz dictate-windows.zip > SHA256SUMS)
echo "Dictate ${VERSION}:"
cat dist/SHA256SUMS
