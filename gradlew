#!/usr/bin/env sh
set -e
GRADLE_VERSION="8.4"
GRADLE_USER_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}"
DIST_DIR="$GRADLE_USER_HOME/wrapper/dists/gradle-${GRADLE_VERSION}-bin"
if command -v gradle >/dev/null 2>&1; then
  exec gradle "$@"
fi
mkdir -p "$DIST_DIR"
ZIP_PATH="$DIST_DIR/gradle-${GRADLE_VERSION}-bin.zip"
if [ ! -f "$ZIP_PATH" ]; then
  curl -fsSL "https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip" -o "$ZIP_PATH"
fi
unzip -oq "$ZIP_PATH" -d "$DIST_DIR"
BIN_PATH=$(find "$DIST_DIR" -maxdepth 3 -type f -name gradle | head -n 1)
chmod +x "$BIN_PATH"
exec "$BIN_PATH" "$@"
