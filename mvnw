#!/bin/sh
set -e
BASE_DIR=$(cd "$(dirname "$0")" && pwd)
PROPS="$BASE_DIR/.mvn/wrapper/maven-wrapper.properties"
DIST_URL=$(grep '^distributionUrl=' "$PROPS" | cut -d= -f2- | tr -d '\r')
ARCHIVE=$(basename "$DIST_URL" .zip)
MAVEN_HOME_DIR="${MAVEN_USER_HOME:-$HOME/.m2}/wrapper/dists/$ARCHIVE"
if [ ! -x "$MAVEN_HOME_DIR/bin/mvn" ]; then
  TMP_DIR=$(mktemp -d)
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL -o "$TMP_DIR/maven.zip" "$DIST_URL"
  else
    wget -q -O "$TMP_DIR/maven.zip" "$DIST_URL"
  fi
  unzip -q "$TMP_DIR/maven.zip" -d "$TMP_DIR"
  mkdir -p "$(dirname "$MAVEN_HOME_DIR")"
  rm -rf "$MAVEN_HOME_DIR"
  mv "$TMP_DIR/${ARCHIVE%-bin}" "$MAVEN_HOME_DIR"
  chmod +x "$MAVEN_HOME_DIR/bin/mvn"
  rm -rf "$TMP_DIR"
fi
exec "$MAVEN_HOME_DIR/bin/mvn" "$@"
