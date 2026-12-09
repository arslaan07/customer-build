#!/usr/bin/env bash
set -euo pipefail

case "$RUNNER_OS" in
    Windows) SDK_OS="Win" ;;
    Linux) SDK_OS="Linux" ;;
    macOS) SDK_OS="Mac" ;;
    *) echo "Unknown OS: $RUNNER_OS"; exit 1 ;;
esac

VERSION="${SDK_VERSION:-}"
if [ -z "$VERSION" ]; then
    echo "SDK_VERSION is not set"
    exit 1
fi

URL="https://dl.cryptlex.com/downloads/v${VERSION}/LexActivator-${SDK_OS}.zip"
echo "Downloading LexActivator SDK from $URL"

curl -fsSL "$URL" -o file.zip
unzip -q file.zip -d sdk
find sdk -type f