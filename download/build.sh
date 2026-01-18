#!/bin/bash
# Cross-platform build script for macOS/Linux
# Usage: ./build.sh [RID]
# RID examples: osx-x64, osx-arm64, linux-x64, linux-arm64

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Default to current platform
if [[ -z "$1" ]]; then
    if [[ "$(uname)" == "Darwin" ]]; then
        if [[ "$(uname -m)" == "arm64" ]]; then
            RID="osx-arm64"
        else
            RID="osx-x64"
        fi
    else
        RID="linux-x64"
    fi
else
    RID="$1"
fi

echo "Building parser CLI for $RID..."
dotnet publish "$PROJECT_ROOT/parser/parser.csproj" \
    -c Release \
    -r "$RID" \
    --self-contained \
    -p:PublishSingleFile=true \
    -o "$SCRIPT_DIR"

echo ""
echo "Build complete! Output: $SCRIPT_DIR/parser"
echo ""
echo "To test: ./parser all | head -50"
