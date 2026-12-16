#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")/.."
version=${1:-1.95+modern1}
dpkg --validate-version "$version"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
install -d "$stage/DEBIAN" "$stage/usr/bin" "$stage/usr/share/remarkable" "$stage/usr/share/applications" "$stage/usr/share/icons/hicolor/scalable/apps" "$stage/usr/share/doc/remarkable" "$stage/usr/share/glib-2.0/schemas"
sed "s/^Version:.*/Version: $version/; s/^Priority:.*/Priority: optional/" debian/control > "$stage/DEBIAN/control"
for path in remarkable remarkable_lib pdfkit data bin; do
    cp -R "$path" "$stage/usr/share/remarkable/"
done
find "$stage" -type d -name __pycache__ -prune -exec rm -rf {} +
install -m755 run.sh "$stage/usr/share/remarkable/run.sh"
ln -s ../share/remarkable/run.sh "$stage/usr/bin/remarkable"
install -m644 remarkable.desktop "$stage/usr/share/applications/remarkable.desktop"
install -m644 data/media/remarkable.svg "$stage/usr/share/icons/hicolor/scalable/apps/remarkable.svg"
install -m644 LICENSE "$stage/usr/share/doc/remarkable/copyright"
install -m644 data/glib-2.0/schemas/*.xml "$stage/usr/share/glib-2.0/schemas/"
mkdir -p dist
dpkg-deb --root-owner-group --build "$stage" "dist/remarkable_${version}_all.deb"
