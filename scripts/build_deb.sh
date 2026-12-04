#!/usr/bin/env bash
# Wraps the Rust Folio binary (suite-rs crates/folio) into the `folio` .deb.
#   scripts/build_deb.sh <folio binary> <version> <out dir>
# Same layout as the Python builds (/opt/folio/Folio + /usr/bin/folio), so upgrades replace them in place and
# anything pointing at /opt/folio/Folio keeps working.
set -euo pipefail
bin=$1 version=$2 out=$3
here=$(cd "$(dirname "$0")/.." && pwd)
id=io.github.quezka.Folio
arch=$(dpkg --print-architecture)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
install -Dm755 "$bin" "$stage/opt/folio/Folio"
# access helper beside the app (folio looks in <exe dir>/java)
install -Dm644 "$here/build/java/FolioAccess.jar" "$stage/opt/folio/java/FolioAccess.jar"
mkdir -p "$stage/usr/bin"
ln -s /opt/folio/Folio "$stage/usr/bin/folio"
install -Dm644 "$here/packaging/$id.desktop" "$stage/usr/share/applications/$id.desktop"
install -Dm644 "$here/packaging/$id.metainfo.xml" "$stage/usr/share/metainfo/$id.metainfo.xml"
install -Dm644 "$here/packaging/$id.xml" "$stage/usr/share/mime/packages/$id.xml"
install -Dm644 "$here/folio/assets/icon.svg" "$stage/usr/share/icons/hicolor/scalable/apps/$id.svg"
"$bin" --write-icon "$stage/icon.png"
install -Dm644 "$stage/icon.png" "$stage/usr/share/icons/hicolor/256x256/apps/$id.png"
rm "$stage/icon.png"
mkdir -p "$stage/usr/share/doc/folio"
cat > "$stage/usr/share/doc/folio/copyright" <<COPY
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: Folio
Source: https://github.com/Quezka/folio

Files: *
Copyright: $(date +%Y) Quezka <arsdom15@gmail.com>
License: GPL-3.0-or-later
 On Debian systems, the full text of the GNU General Public License version 3
 can be found in /usr/share/common-licenses/GPL-3.
COPY
size=$(du -sk "$stage/opt" "$stage/usr" | awk '{s+=$1} END {print s}')
mkdir -p "$stage/DEBIAN"
cat > "$stage/DEBIAN/control" <<CONTROL
Package: folio
Version: $version
Architecture: $arch
Maintainer: Quezka <arsdom15@gmail.com>
Installed-Size: $size
Depends: libc6, libxkbcommon0, libwayland-client0, libvulkan1 | libegl1, libdbus-1-3, default-jre-headless | java-runtime-headless
Section: utils
Priority: optional
Homepage: https://github.com/Quezka/folio
Description: a friendly database for tables, queries, forms and reports
 Folio keeps your data in a single SQLite file: edit tables in a datasheet,
 build queries visually, make forms and print grouped reports.
CONTROL
mkdir -p "$out"
dpkg-deb --root-owner-group -Zxz --build "$stage" "$out/folio_${version}_${arch}.deb"
