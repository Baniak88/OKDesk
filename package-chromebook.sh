#!/usr/bin/env bash
set -euo pipefail
deb=${1:?Provide the built RustDesk deb}
arch=$(dpkg-deb -f "$deb" Architecture)
case "$arch" in amd64|arm64) ;; *) exit 2;; esac
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
dpkg-deb -x "$deb" "$tmp/source"
app="$tmp/source/usr/share/rustdesk"
test -x "$app/rustdesk"
test -f "$app/lib/librustdesk.so"
out="$tmp/pkg"
mkdir -p "$out"/{opt/okdesk,DEBIAN,usr/bin,usr/share/applications,usr/share/doc/okdesk}
cp -a "$app"/{data,lib,rustdesk} "$out/opt/okdesk/"
cp "$(dirname "$0")/LICENSE" "$out/usr/share/doc/okdesk/copyright"
cat > "$out/DEBIAN/control" <<EOF
Package: okdesk
Version: 0.1.0-1
Architecture: $arch
Maintainer: OKDesk <211062045+Baniak88@users.noreply.github.com>
Depends: $(dpkg-deb -f "$deb" Depends)
Homepage: https://github.com/Baniak88/OKDesk
Description: OKDesk remote support client for Chromebook Linux
 Based on RustDesk. Starts with --no-server and installs no system service.
EOF
cat > "$out/usr/bin/okdesk" <<'EOF'
#!/bin/sh
exec /opt/okdesk/rustdesk --no-server
EOF
chmod 755 "$out/usr/bin/okdesk"
cat > "$out/usr/share/applications/okdesk.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=OKDesk
Exec=/usr/bin/okdesk
Icon=computer
Terminal=false
Categories=Network;RemoteAccess;
EOF
file="OKDesk-Chromebook-$arch.deb"
dpkg-deb --root-owner-group -Zxz --build "$out" "$file"
dpkg-deb -c "$file" > "$tmp/list"
grep -F './usr/bin/okdesk' "$tmp/list"
grep -F './usr/share/applications/okdesk.desktop' "$tmp/list"
sha256sum "$file" > "$file.sha256"
