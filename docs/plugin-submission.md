# ChatGPT plugin submission kit

- Name: `Watchletic`
- Short description: `Analyze and safely manage your Watchletic training data.`
- Website and MCP documentation: `https://app.watchletic.com/mcp`
- Privacy: `https://app.watchletic.com/privacy`
- Terms: `https://app.watchletic.com/terms`
- Support: `https://app.watchletic.com/support`
- Universal MCP server: `https://api.watchletic.com/mcp`
- Authentication: OAuth 2.1 authorization code with S256 PKCE, Client ID Metadata Documents and dynamic client registration, exact resource binding, rotating refresh tokens, and revocation

The machine-readable review cases and apply-tool annotation justifications are in `chatgpt-app-submission.json`. Do not put reviewer passwords, OAuth credentials, domain-verification tokens, workout exports, or user data in this repository.

Before submission, use a dedicated production reviewer account with Watchletic Club and representative activities, raw samples, readiness, analytics, routes, and structured workouts. Provide its credentials only through OpenAI's secure reviewer field. Verify the universal production endpoint in ChatGPT developer mode before scanning tools and submitting from the verified OpenAI Platform organization.

If OpenAI provides a domain-verification challenge, deploy the exact requested token and path on the relevant Watchletic domain, verify it, and then remove or rotate it only when OpenAI says it is safe to do so.
