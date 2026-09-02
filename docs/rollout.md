# Rollout

The server keeps public API authorization and data access behind `PUBLIC_API_ROLLOUT`:

- `disabled` — default; no account can authorize or access data.
- `internal-read` — all active Premium users can authorize Read-only sessions.
- `internal-full` — all active Premium users can authorize Read-only or Full sessions.
- `premium-beta` — all active Premium users can use either mode while the beta experience is being verified.
- `general` — all active Premium users can use either mode.

There is no owner-ID allowlist. A stage applies uniformly to every active Premium user. Moving between stages does not publish these repositories or register third-party OAuth clients. The only accepted public client remains `watchletic-cli`.

If a stage is rolled back, `/me`, refresh-token or access-token revocation, and the in-app authorized-session page remain usable. Data operations and new token refreshes stay blocked until the account and stage are eligible again.
