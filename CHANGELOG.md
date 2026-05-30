## Unreleased

### Added

- WebSocket transport: `GET /v1/responses` now accepts WebSocket upgrades and
  streams Responses-shaped events back over the socket, matching the protocol
  Codex Desktop uses for its initial connection probe. A new
  `WebSocketStreamAdapter` translates SSE chunks into WebSocket text frames.
- zstd request decompression: the `POST /v1/responses` handler now detects
  zstd-compressed request bodies (magic bytes `28 b5 2f fd`) and transparently
  decompresses them before JSON parsing, fixing 400 errors when Codex Desktop
  sends zstd-compressed payloads.
- Unknown model fallback: `_route()` now falls back to the first configured
  model in `models.json` instead of returning 404 when Codex Desktop sends
  internal model names like `gpt-5.4`. A log line is printed on fallback.
- `zstandard` added to `dependencies` in `pyproject.toml`.

### Changed

- Reframed the project for personal use. Authors and repository URLs updated.

## 2026-05-25 — Auth-gated ChatGPT passthrough + docs hardening

### Added

- `settings.chatgpt_passthrough_available()` checks `~/.codex/auth.json` for a
  usable `tokens.access_token`. The synthetic `gpt-5.5` slug is now only
  advertised in `/health`, `/v1/models`, `codex-shim list`, and the generated
  `custom_model_catalog.json` while that token is present.
- `_load_models()` in the CLI wraps model settings loading with actionable
  errors for missing files and invalid JSON.
- `_entrypoint()` in the CLI catches `BrokenPipeError` at the boundary so
  piping `codex-shim list` into `head`/`grep` exits cleanly instead of dumping
  a traceback.
- Regression tests covering auth-gating, CLI error UX, settings aliases, and
  catalog generation.

### Changed

- `/health` payload now includes `chatgpt_passthrough: bool` and reports the
  real model count instead of always-plus-one.
- `cli._resolve_model_slug("gpt-5.5", ...)` raises `SystemExit` telling the
  user to run `codex login` when auth.json is missing, instead of returning a
  slug that would 401 on first request.
- `default_model_slug` picks the first configured BYOK model when passthrough
  is not usable, instead of unconditionally returning `gpt-5.5`.
- README install section recommends `pip install -e .` as the primary path.
- README benchmarking section: replaced an unsupported "7x fewer input tokens
  / 5–10x faster" claim with honest anecdata and a note that no reproducible
  benchmark script ships with the repo yet.

### Fixed

- Codex Desktop picker / `/v1/models` no longer offers `gpt-5.5` when there's
  no Codex login, removing the misleading "select it to get a 401" footgun.

## 2026-05-25 — Initial public hardening

### Added

- Public-grade README rewrite covering install, ChatGPT passthrough, tool
  calls, computer use, prompt catching/proxy patterns, benchmarking, security,
  limitations, troubleshooting, and contributing.
- `pyproject.toml` build-system, `readme`, `license`, `authors`, `keywords`,
  classifiers, and project URLs.
