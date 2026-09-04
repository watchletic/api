# Changelog

## 1.1.0

- Add the canonical schema-version-2 `/context` endpoint.
- Document the universal Watchletic MCP, OAuth 2.1 flow, ChatGPT setup, connected apps, and preview/apply confirmation model.
- Generalize authentication documentation beyond the CLI while preserving the fixed CLI flow.

## Unreleased

- Add the initial Watchletic Data API v1 contract.
- Use `structured-workouts` consistently across the entire public contract.
- Add operation IDs, required request bodies, exact success statuses, typed responses, examples, and stable error-code enums.
- Mark server-owned fields as read-only; allow `completedAt` but not `external` in structured-workout writes.
