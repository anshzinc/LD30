#!/usr/bin/env bash
# Builds ET Invasion as an installable Android app: android/ET-Invasion.apk
#
# The app is a full-screen WebView that plays the same index.html as the
# browser version, with Ruffle (the Flash emulator) and LD30.swf bundled in,
# so it works offline.
#
# Needs: JDK 17+, the Android SDK (ANDROID_HOME or local.properties), curl.
set -euo pipefail

cd "$(dirname "$0")"
REPO=..

# Must match the Ruffle version index.html loads from unpkg.
RUFFLE_VERSION=0.8.0
# sha512 of https://registry.npmjs.org/@ruffle-rs/ruffle/-/ruffle-0.8.0.tgz
# (same as `npm view @ruffle-rs/ruffle@0.8.0 dist.integrity`)
RUFFLE_SHA512=ccdde2d471634ab1f4561754973d1ce45776695a98cf8a604385259a6789fc6742708760225e2e58e74fc06f8ba14ff826eb8d0273de723b682db8224934420b
CDN_URL="https://unpkg.com/@ruffle-rs/ruffle@${RUFFLE_VERSION}/ruffle.js"

WWW=app/src/main/assets/www
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

echo "==> Downloading Ruffle ${RUFFLE_VERSION}"
curl -fsSL -o "$TMP/ruffle.tgz" "https://registry.npmjs.org/@ruffle-rs/ruffle/-/ruffle-${RUFFLE_VERSION}.tgz"
echo "${RUFFLE_SHA512}  $TMP/ruffle.tgz" | shasum -a 512 -c - >/dev/null
mkdir "$TMP/ruffle"
tar -xzf "$TMP/ruffle.tgz" -C "$TMP/ruffle"

echo "==> Bundling the game into $WWW"
rm -rf "$WWW"
mkdir -p "$WWW/ruffle" "$WWW/LD30/export/flash/bin"
cp "$TMP"/ruffle/package/*.js "$TMP"/ruffle/package/*.wasm "$WWW/ruffle/"
cp "$REPO/LD30/export/flash/bin/LD30.swf" "$WWW/LD30/export/flash/bin/"
# Same page as the browser version, but loading the bundled Ruffle.
sed "s#${CDN_URL}#ruffle/ruffle.js#" "$REPO/index.html" > "$WWW/index.html"
if ! grep -q 'src="ruffle/ruffle.js"' "$WWW/index.html"; then
  echo "index.html doesn't load ${CDN_URL}; update RUFFLE_VERSION and RUFFLE_SHA512 here to match it." >&2
  exit 1
fi

echo "==> Building the APK"
./gradlew --quiet assembleDebug
cp app/build/outputs/apk/debug/app-debug.apk ET-Invasion.apk
echo "==> Done: android/ET-Invasion.apk"
