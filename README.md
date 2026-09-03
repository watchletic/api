# Watchletic Data API

The public OpenAPI 3.1 contract and documentation for the Watchletic Data API. Watchletic Club membership is required for data access, but not for authorization or session management.

The runtime validation schemas are canonical in the private Watchletic server repository. This repository receives a deterministic export of those schemas. `openapi/watchletic-v1.sha256` records the exact contract hash.

The API base URL is `https://api.watchletic.com/v1`. Only the official Watchletic CLI public client is supported initially.

Bulk exports are asynchronous and expire after 24 hours. Each ZIP contains `manifest.json`, sanitized `metadata.json`, and the requested per-activity formats; manifest entries explicitly report missing raw data or unavailable formats.

## Contents

- `openapi/watchletic-v1.yaml` — generated OpenAPI 3.1 specification
- `docs/authentication.md` — authorization-code + PKCE flow
- `docs/errors.md` — stable error envelope and codes
- `docs/rollout.md` — server-side rollout stages
- `examples/` — request and structured-workout batch examples

The canonical repository will be [watchletic/api](https://github.com/watchletic/api). This local checkout is not connected to a remote or published yet.

## License

The specification and documentation are available under the MIT License. Watchletic's server and service remain separately licensed.
