#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/packaging/lunduke-linux-kernel"
OUT="$ROOT/out"
mkdir -p "$OUT"
VER="$(sed -n 's/^Version: //p' "$SRC/DEBIAN/control")"
DEB="$OUT/lunduke-linux-kernel_${VER}_all.deb"
dpkg-deb --root-owner-group --build "$SRC" "$DEB"
echo "Wrote $DEB"
