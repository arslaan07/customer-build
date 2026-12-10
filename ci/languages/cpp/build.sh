#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="test/lexhello"
BUILD_DIR="build"
OUT_DIR="out"
APP_NAME="lexhello"

# CMake needs full paths. On Windows, Git Bash writes paths as /d/a/...,
# which CMake doesn't understand, so convert them to D:/a/...
if [ "$RUNNER_OS" = "Windows" ]; then
    ROOT="$(cygpath -m "$PWD")"
else
    ROOT="$PWD"
fi
SDK="$ROOT/sdk"

# Which LexActivator files to use on this OS (the table from Milestone 3)
case "$RUNNER_OS" in
    Windows)
        LIB="$SDK/libs/vc14/x64/LexActivator.lib"       # used while linking
        RUNTIME="$SDK/libs/vc14/x64/LexActivator.dll"   # ships with the program
        PROGRAM="$BUILD_DIR/Release/$APP_NAME.exe" ;;
    Linux)
        LIB="$SDK/libs/gcc/amd64/libLexActivator.so"
        RUNTIME="$LIB"
        PROGRAM="$BUILD_DIR/$APP_NAME" ;;
    macOS)
        LIB="$SDK/libs/clang/universal/libLexActivator.dylib"
        RUNTIME="$LIB"
        PROGRAM="$BUILD_DIR/$APP_NAME" ;;
    *) echo "Unknown OS: $RUNNER_OS"; exit 1 ;;
esac

echo "Preparing the build..."
cmake -S "$SRC_DIR" -B "$BUILD_DIR" \
    -DCMAKE_BUILD_TYPE=Release \
    -DLEX_INCLUDE_DIR="$SDK/headers" \
    -DLEX_LIB="$LIB"

echo "Compiling..."
cmake --build "$BUILD_DIR" --config Release

echo "Collecting the program and the LexActivator library..."
mkdir -p "$OUT_DIR"
cp "$PROGRAM" "$OUT_DIR/"
cp "$RUNTIME" "$OUT_DIR/"

echo "Done:"
ls -la "$OUT_DIR"