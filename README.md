# Watchletic Data API

The public OpenAPI 3.1 contract and documentation for the Watchletic Data API. Watchletic Club membership is required for data access, but not for authorization or session management.

The runtime validation schemas are canonical in the private Watchletic server repository. This repository receives a deterministic export of those schemas. `openapi/watchletic-v1.sha256` records the exact contract hash.

The REST API base URL is `https://api.watchletic.com/v1`. The universal Streamable HTTP MCP endpoint for ChatGPT, Codex, Claude, and other compatible clients is `https://api.watchletic.com/mcp`.

Bulk exports are asynchronous and expire after 24 hours. Each ZIP contains `manifest.json`, sanitized `metadata.json`, and the requested per-activity formats; manifest entries explicitly report missing raw data or unavailable formats.

## Contents

- `openapi/watchletic-v1.yaml` — generated OpenAPI 3.1 specification
- `docs/authentication.md` — authorization-code + PKCE flow
- `docs/mcp.md` — universal MCP endpoint, tools, safety, and data handling
- `docs/chatgpt.md` — ChatGPT connection and review preparation
- `docs/plugin-submission.md` and `chatgpt-app-submission.json` — public listing preparation
- `docs/errors.md` — stable error envelope and codes
- `docs/rollout.md` — server-side rollout stages
- `examples/` — request and structured-workout batch examples

The canonical repository is [watchletic/api](https://github.com/watchletic/api).

## License

The specification and documentation are available under the MIT License. Watchletic's server and service remain separately licensed.

## Direct structured-workout changes

Create, update, delete, and batch requests need no separate validation call, preview, or per-action approval. Write access, server-side request validation, ownership, revision checks, and Idempotency-Key headers remain required. `POST /structured-workouts/validate` is an optional read-only preview. Batch `validationId` is optional; if supplied, it must match the operations.
