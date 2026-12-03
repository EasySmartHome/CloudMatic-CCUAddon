#!/bin/sh
# Builds only the GUI update for CCUs: guiupd/guiupgrade.sh + www/ -> dist/guiupdate.tar.gz
# The CCU compares the MD5 of index.cgi with the value in getaddonsv3.php and downloads the package when they differ.
#
# Usage: scripts/build-guiupdate.sh [expected-version]
#   expected-version: optional, e.g. v2025120601; must match the <title> in www/index.cgi
set -eu

cd "$(dirname "$0")/.."

TAR=tar
command -v gtar >/dev/null 2>&1 && TAR=gtar
"$TAR" --version 2>/dev/null | grep -q "GNU tar" || { echo "GNU tar is required (macOS: brew install gnu-tar)" >&2; exit 1; }

VERSION=$(sed -n 's/.*<title>CloudMatic (\(v[0-9]*\))<\/title>.*/\1/p' www/index.cgi | head -n 1)
[ -n "$VERSION" ] || { echo "No version found in the <title> of www/index.cgi" >&2; exit 1; }
if [ $# -ge 1 ] && [ "$1" != "$VERSION" ]; then
  echo "Version mismatch: expected $1, www/index.cgi says $VERSION" >&2
  exit 1
fi

rm -rf dist
mkdir -p dist/stage/guiupd
cp guiupd/guiupgrade.sh dist/stage/guiupd/
cp -R www dist/stage/guiupd/www
chmod 755 dist/stage/guiupd/guiupgrade.sh dist/stage/guiupd/www/*.cgi

"$TAR" -C dist/stage --owner=0 --group=0 --numeric-owner --sort=name -czf dist/guiupdate.tar.gz guiupd
rm -rf dist/stage

INDEX_MD5=$(md5sum www/index.cgi | cut -d ' ' -f 1)
( cd dist && sha256sum guiupdate.tar.gz > guiupdate.tar.gz.sha256 )
printf '%s\n' "$INDEX_MD5" > dist/index.cgi.md5

echo "version:       $VERSION"
echo "index.cgi md5: $INDEX_MD5"
cat dist/guiupdate.tar.gz.sha256
