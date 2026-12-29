# Project agent protocol

Goal: verify a reproducible source build and launch of an existing upstream application on macOS, and measure actual coordination. Do not reproduce proprietary game content or publish original game assets. Keep upstream as a pinned, unchanged Git submodule; project-owned changes belong here.

## Coordination
- Primary agent owns scope, interfaces, integration, and acceptance. Prefer Astra Medium where supported; record actual runtime selection, not assumptions.
- Investigation: Terra Low; QA: Terra Medium; platform/build implementation and independent technical review: Sol Medium where supported.
- Simple tasks run directly; at most two child agents concurrently, no recursive delegation. Give each one an exclusive write scope or read-only research scope and acceptance evidence.
- First obtain upstream build documentation, pin a ref, verify network/toolchain, build, then perform independent QA. Do not claim an unexecuted step was passed.
- Record requested/actual model, effort, input, cached input, output, reasoning tokens, retries, acceptance status, and coordination observations. Unknown means unknown; never estimate usage without a receipt.
- Preserve local user data. Never publish ROMs, asset archives containing original game assets, saves, or private local logs. No global configuration or credential changes. Ask when required access is missing.
