# Authentication

Watchletic uses authorization code with PKCE for one fixed public client, `watchletic-cli`. Any signed-in Watchletic user can authorize the CLI and manage its session. Access to Watchletic data requires an active Watchletic Club membership.

1. The CLI generates a verifier, its S256 challenge, a random state, and a loopback callback at `http://127.0.0.1:{port}/callback`.
2. It opens `https://app.watchletic.com/api-access/authorize` with those values.
3. After sign-in, the user chooses Read-only (the default) or Full access and approves the named session.
4. The app submits the approval to `POST /auth/authorize` using the user's existing Watchletic sign-in.
5. The CLI receives the one-time code and exchanges it at `POST /auth/token` with the verifier.

Access tokens are opaque and valid for one hour. Refresh tokens are opaque, rotate on every use, and are valid for up to 90 days. Watchletic stores hashes, never the bearer credentials. Reusing a rotated refresh token revokes its session.

Read-only sessions can read data and validate proposed structured-workout batches. Full sessions can mutate data after the CLI obtains explicit confirmation. Without an active Watchletic Club membership, `/me`, `/catalog`, token refresh, session revocation, and app-side session management remain available, while data endpoints return `premium_required`.
