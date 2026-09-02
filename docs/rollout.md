# Rollout

The server keeps public API authorization and data access behind `PUBLIC_API_ROLLOUT`:

- `disabled` — default; no account can authorize or access data.
- `internal-read` — owners in `PUBLIC_API_OWNER_IDS` can authorize Read-only sessions.
- `internal-full` — allowlisted owners can authorize Read-only or Full sessions.
- `premium-beta` — invited Premium owners in the allowlist can use either mode.
- `general` — all active Premium users can use either mode.

`PUBLIC_API_OWNER_IDS` is a comma-separated server-only owner-ID allowlist. Moving between stages does not publish these repositories or register third-party OAuth clients. The only accepted public client remains `watchletic-cli`.

If a stage is rolled back, `/me`, refresh-token or access-token revocation, and the in-app authorized-session page remain usable. Data operations and new token refreshes stay blocked until the account and stage are eligible again.
