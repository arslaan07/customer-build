#!usr/bin/env bash
set -euo pipefail

SRC_DIR="../test/hello"
BUILD_DIR="../build"
OUT_DIR="../out"

echo "preparing the build..."
cmake -S "$SRC_DIR" -B "$BUILD_DIR" -DCMAKE_BUILD_TYPE=Release

echo "compiling..."
cmake --build "$BUILD_DIR" --config Release

echo "collectiong the program..."
mkdir -p "$OUT_DIR"

case "$RUNNER_OS" in
    Windows)
        cp "$BUILD_DIR/Release/hello.exe" "$OUT_DIR/"
        ;;
    Linux)
        cp "$BUILD_DIR/hello" "$OUT_DIR/"
        ;;
    macOS)
        cp "$BUILD_DIR/hello" "$OUT_DIR/"
        ;;
    *)
        echo "Unknown OS: $RUNNER_OS"
        exit 1
        ;;
esac

echo "done..."
ls -la "$OUT_DIR"