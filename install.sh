#!/bin/sh
# depage installer: downloads the Linux x86_64 release tarball,
# verifies its SHA256 checksum, and installs the binary.
set -eu

VERSION="${DEPAGE_VERSION:-v0.1.0}"
INSTALL_DIR="${DEPAGE_INSTALL_DIR:-$HOME/.local/bin}"
BASE_URL="${DEPAGE_BASE_URL:-https://github.com/frpboy/depage/releases/download/$VERSION}"
ARCHIVE="depage-$VERSION-linux-x86_64.tar.gz"

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) ;;
  *)
    echo "depage: prebuilt binary is Linux x86_64 only." >&2
    echo "Build from source: https://github.com/frpboy/depage" >&2
    exit 1
    ;;
esac

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT INT TERM

echo "Downloading depage $VERSION..."
curl -fsSL "$BASE_URL/$ARCHIVE" -o "$TMP/$ARCHIVE"
curl -fsSL "$BASE_URL/$ARCHIVE.sha256" -o "$TMP/$ARCHIVE.sha256"

echo "Verifying SHA256..."
(cd "$TMP" && sha256sum -c "$ARCHIVE.sha256" > /dev/null)

tar -xzf "$TMP/$ARCHIVE" -C "$TMP"
mkdir -p "$INSTALL_DIR"
install -m 0755 "$TMP/depage-$VERSION-linux-x86_64/depage" "$INSTALL_DIR/depage"

echo "Installed: $INSTALL_DIR/depage"
"$INSTALL_DIR/depage" --version
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *) echo "Note: $INSTALL_DIR is not on your PATH." ;;
esac
