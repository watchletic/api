# Universal Watchletic MCP

Use `https://api.watchletic.com/mcp` as the Streamable HTTP MCP endpoint. The same endpoint and tool catalog serve ChatGPT, Codex, Claude, and other compatible clients.

## Access and scopes

OAuth discovery and dynamic client registration are described in [authentication.md](authentication.md). Full access is selected by default; users may choose Read-only (`watchletic.read`) instead. Full access additionally approves `watchletic.write`. A connection may be authorized without Watchletic Club, but data and preview/apply tools return `premium_required` until membership is active.

Users can review and revoke connected apps from API access settings in Watchletic. Provider credentials, OAuth bearer values, internal session records, storage details, owner IDs, and request IDs are not returned by MCP tools.

## Capabilities

The MCP exposes remotely meaningful settings, schema-version-2 training context, structured workouts and atomic batches, activities and selected raw channels, all supported activity exports, bulk exports, saved routes, layouts, logical Bluetooth profiles, readiness, analytics, training load, integration actions, and cloud live-tracking summaries.

Hardware scanning, pairing, device locators, starting or streaming live sessions, and purchasing Watchletic Club remain outside MCP. Hosted integration authorization continues in the Watchletic browser flow.

## Sensitive data

Workout history can include health and fitness signals. Routes and location samples can reveal precise location. Live-tracking recipients can contain personal contact information. Tool descriptions disclose these cases; settings exclude live recipients unless the caller explicitly requests them. Agents should start with `get_training_context` and request selected raw channels only to answer a specific question.

## Changes and confirmation

Structured-workout create, update, delete, and batch apply tools can run directly with Full access. No separate validation call, preview, or per-action confirmation is required. Supply `idempotencyKey` (1–200 characters) and reuse it only for retries of the same request. Single updates and deletions require the current `revision`; batch updates and deletions require `expectedRevision`. The server always validates requests and commits batches atomically.

`validate_structured_workout_batch` and the focused preview tools remain optional read-only helpers. Existing calls with confirmation tokens remain supported; supplied tokens must still match the action and authorized session. API batch `validationId` is optional but verified when supplied.

Other mutations, including structured-workout clone and share-code import, still use focused preview/apply pairs. Their previews return an action summary, before/after diff, warnings, a confirmation token, and the unchanged action payload. Previews have no time limit; apply checks authorization and current revisions and replays completed responses when the same token is retried. Agents must show those previews and obtain explicit confirmation immediately before apply.

## Files

File tools return sanitized metadata, an MCP resource URI, and a narrowly scoped HTTPS download URL. MCP grants expire after ten minutes; bulk export artifacts expire after 24 hours. Missing cloud samples return `raw_data_unavailable`, and manifests report partial exports instead of implying missing data can be recovered.
