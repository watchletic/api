# Availability

Any signed-in Watchletic user can authorize Read-only or Full CLI access and manage or revoke the resulting session. Data endpoints check Watchletic Club membership on every request. `/me`, `/catalog`, token refresh, authorization, and revocation remain available without an active membership.

The API does not use owner-ID allowlists or per-account rollout gates. The only accepted public client remains `watchletic-cli`.
