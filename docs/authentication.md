# Authentication

Watchletic uses OAuth 2.1 authorization code with S256 PKCE for public clients. Any signed-in Watchletic user can authorize and revoke a connected client. Access to Watchletic data requires an active Watchletic Club membership, but authorization, token refresh, account status, and revocation remain available without one.

## Universal MCP clients

The protected resource is exactly `https://api.watchletic.com/mcp`. Clients discover OAuth metadata at:

- `https://api.watchletic.com/.well-known/oauth-protected-resource/mcp`
- `https://api.watchletic.com/.well-known/oauth-authorization-server`

Compatible public clients register at `POST https://api.watchletic.com/oauth/register`, then authorize at `/oauth/authorize` and exchange or refresh tokens at `/oauth/token`. Authorization requests must bind the exact `resource`, an exact registered redirect URI, and an S256 challenge. HTTPS redirects are supported, as are loopback HTTP redirects for local clients.

Scopes are `watchletic.read` and optional `watchletic.write`. The Watchletic authorization page selects Read-only by default. The user may approve a requested Full-access connection. MCP access tokens are valid for one hour and rotating refresh tokens for 180 days from issuance or the most recent successful refresh. Reuse detection revokes the affected connection.

## Watchletic CLI

1. The CLI generates a verifier, its S256 challenge, a random state, and a loopback callback at `http://127.0.0.1:{port}/callback`.
2. It opens `https://app.watchletic.com/api-access/authorize` with those values.
3. After sign-in, the user chooses Read-only (the default) or Full access and approves the named session.
4. The app submits the approval to `POST /auth/authorize` using the user's existing Watchletic sign-in.
5. The CLI receives the one-time code and exchanges it at `POST /auth/token` with the verifier.

Access tokens are opaque and valid for one hour. Refresh tokens are opaque, rotate on every use, and are valid for 180 days from issuance or the most recent successful refresh. Watchletic stores hashes, never the bearer credentials. Reusing a rotated refresh token revokes its session.

Read-only sessions can read data and validate proposed structured-workout batches. Full sessions can create, edit, delete, and batch structured workouts directly without separate validation or per-action confirmation. Other mutations retain their preview-and-confirm workflow. The app-side API access page lists both CLI and MCP connections as connected apps without exposing their credentials or internal IDs.
