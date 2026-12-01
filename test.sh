#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/pkg"/{DEBIAN,usr/bin}
cat > "$tmp/pkg/DEBIAN/control" <<'EOF'
Package: platform-build-probe
Version: 1.0
Architecture: all
Maintainer: LinuxKernelBuilder <build@example.invalid>
Description: Package extraction and executable mode fixture
EOF
printf '#!/bin/sh\nprintf "package-ok\\n"\n' > "$tmp/pkg/usr/bin/probe"
chmod 755 "$tmp/pkg/usr/bin/probe"
./run.sh "$tmp/pkg" "$tmp/probe.deb"
dpkg-deb -x "$tmp/probe.deb" "$tmp/extracted"
test "$("$tmp/extracted/usr/bin/probe")" = package-ok
