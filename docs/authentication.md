# Authentication

Watchletic uses authorization code with PKCE for one fixed public client, `watchletic-cli`. API access requires an active Watchletic Premium subscription.

1. The CLI generates a verifier, its S256 challenge, a random state, and a loopback callback at `http://127.0.0.1:{port}/callback`.
2. It opens `https://app.watchletic.com/api-access/authorize` with those values.
3. After sign-in, the user chooses Read-only (the default) or Full access and approves the named session.
4. The app submits the approval to `POST /auth/authorize` using the user's existing Watchletic sign-in.
5. The CLI receives the one-time code and exchanges it at `POST /auth/token` with the verifier.

Access tokens are opaque and valid for one hour. Refresh tokens are opaque, rotate on every use, and are valid for up to 90 days. Watchletic stores hashes, never the bearer credentials. Reusing a rotated refresh token revokes its session.

Read-only sessions can read data and validate proposed structured-workout batches. Full sessions can mutate data after the CLI obtains explicit confirmation. If Premium lapses, `/me`, session revocation, and app-side session management remain available, while data access and refresh return `premium_required`.
