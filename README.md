# game-research

macOS build & collaboration experiment using the existing HarbourMasters/Shipwright upstream as an unchanged dependency. This repository owns the build harness, agent rules, and verification records, not the original game assets.

- Upstream: [Shipwright](https://github.com/HarbourMasters/Shipwright), tag 9.3.3, pinned in the submodule.
- Target: Apple Silicon macOS.
- Status: blocked at GitHub connectivity and missing build tools; no build or play acceptance yet.

After restoring network and checking out this repository:

```sh
bash scripts/preflight-macos.sh
brew install sdl2 sdl2_net libpng glew ninja cmake tinyxml2 nlohmann-json libzip opusfile libvorbis
git submodule update --init --recursive
bash scripts/build-macos.sh
```

Full runtime acceptance requires an authorized compatible ROM supplied locally by the user; do not commit or share ROMs, extracted original assets, or saves. See [upstream macOS build instructions](https://github.com/HarbourMasters/Shipwright/blob/9.3.3/docs/BUILDING.md#macos) and [first run record](docs/port/2026-12-29-run-001.md).

