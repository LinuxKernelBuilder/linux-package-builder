#!/usr/bin/env bash
set -euo pipefail
root=$(realpath "${1:?staged package root with DEBIAN/control}")
out=$(realpath -m "${2:?new output .deb}")
[[ ! -e $out && $out != "$root"/* && -f $root/DEBIAN/control ]]
tmp=$(mktemp "$(dirname "$out")/.package.XXXXXX")
trap 'rm -f "$tmp"' EXIT
export SOURCE_DATE_EPOCH=${SOURCE_DATE_EPOCH:-0}
dpkg-deb --root-owner-group --build "$root" "$tmp"
dpkg-deb -f "$tmp" Package Version Architecture
dpkg-deb --contents "$tmp"
mv "$tmp" "$out"
sha256sum "$out"
