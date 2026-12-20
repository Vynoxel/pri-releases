#!/usr/bin/env bash
# Prepares the PC runtime module built into Pri Player: Winlator 10.1.0 (LGPL-2.1, github.com/brunodev85/winlator)
# + pri.patch, as an Android library at runtime/build/winlator/app. Pri Player's Gradle build includes it when present.
# Building it needs NDK 22.1.7171670, CMake 3.22.1 and platform 30 in the Android SDK.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
SRC="$HERE/build/winlator"
TAG=v10.1.0
OPENXR_COMMIT=288d3a7ebc1ad959f62d51da75baa3d27438c499

rm -rf "$SRC"
git init -q "$SRC"
git -C "$SRC" fetch -q --depth 1 https://github.com/brunodev85/winlator "refs/tags/$TAG"
GIT_LFS_SKIP_SMUDGE=1 git -C "$SRC" -c advice.detachedHead=false checkout -q FETCH_HEAD
git -C "$SRC" apply "$HERE/pri.patch"
# Winlator's launcher icons would replace Pri Player's (its mipmap-anydpi-v26 beats Pri's mipmap-anydpi).
rm -rf "$SRC"/app/src/main/res/mipmap-*

# OpenXR-SDK is a submodule pinned by upstream.
X="$SRC/app/src/main/cpp/OpenXR-SDK"
rm -rf "$X"
git init -q "$X"
git -C "$X" fetch -q --depth 1 https://github.com/KhronosGroup/OpenXR-SDK "$OPENXR_COMMIT"
git -C "$X" -c advice.detachedHead=false checkout -q FETCH_HEAD
echo "Ready: $SRC/app (now build Pri Player as usual)"
