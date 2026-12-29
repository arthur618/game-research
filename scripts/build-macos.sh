#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
src="$root/vendor/Shipwright"
expected=f78e25d8cedb516540a3205fd508b743ae7d49d5
if [ "$(uname -s)" != Darwin ]; then echo 'Requires macOS' >&2; exit 1; fi
for tool in git cmake ninja clang; do command -v "$tool" >/dev/null || { echo "Missing $tool" >&2; exit 1; }; done
if [ ! -f "$src/CMakeLists.txt" ]; then echo 'Run git submodule update --init --recursive first.' >&2; exit 1; fi
actual="$(git -C "$src" rev-parse HEAD)"
if [ "$actual" != "$expected" ]; then echo "Unexpected upstream revision: $actual" >&2; exit 1; fi
cd "$src"
cmake -S . -B build-cmake -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build-cmake --target GenerateSohOtr
cmake --build build-cmake
test -x build-cmake/soh/soh-macos
file build-cmake/soh/soh-macos
echo 'Build output verified; launch separately using locally supplied authorized compatible ROM.'
