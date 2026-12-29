#!/usr/bin/env bash
set -u
failed=0
printf 'OS: '; uname -s
printf 'Architecture: '; uname -m
if [ "$(uname -s)" != Darwin ]; then echo 'BLOCKED: requires macOS'; exit 1; fi
sw_vers
for tool in git clang brew cmake ninja; do
  if command -v "$tool" >/dev/null 2>&1; then printf 'OK tool: %s\n' "$tool"; else printf 'MISSING tool: %s\n' "$tool"; failed=1; fi
done
if xcode-select -p >/dev/null 2>&1; then echo 'OK: selected developer tools'; else echo 'MISSING: Xcode or Command Line Tools'; failed=1; fi
if command -v brew >/dev/null 2>&1; then
  if installed="$(HOMEBREW_NO_AUTO_UPDATE=1 brew list --formula -1 2>/dev/null)"; then
    for pkg in sdl2 sdl2_net libpng glew ninja cmake tinyxml2 nlohmann-json libzip opusfile libvorbis; do
      if printf '%s\n' "$installed" | grep -Fxq "$pkg"; then printf 'OK brew: %s\n' "$pkg"; else printf 'MISSING brew formula: %s\n' "$pkg"; failed=1; fi
    done
  else
    echo 'UNKNOWN: unable to inspect Homebrew formula list'
    failed=1
  fi
fi
for url in https://github.com/HarbourMasters/Shipwright.git https://github.com/arthur618/game-research.git; do
  if GIT_TERMINAL_PROMPT=0 git ls-remote "$url" HEAD >/dev/null 2>&1; then printf 'OK network: %s\n' "$url"; else printf 'BLOCKED network: %s\n' "$url"; failed=1; fi
done
exit "$failed"
