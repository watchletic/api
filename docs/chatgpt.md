# ChatGPT setup and review

Watchletic uses the same universal endpoint in ChatGPT developer testing and the public ChatGPT plugin:

```text
https://api.watchletic.com/mcp
```

In ChatGPT developer mode, add the remote MCP URL as a custom app/connector and complete the Watchletic browser authorization. Start with Read-only for analysis. Reconnect with Full access when testing preview/apply behavior. No OpenAI API key is needed by Watchletic because ChatGPT is the MCP client and Watchletic is the OAuth-protected resource server.

Before submission, verify Read-only context analysis, selected raw channels, files, Full-access direct structured-workout create/update/delete and mixed batches, optional read-only validation, preview and confirmed apply for other mutations, scope upgrade, Watchletic Club errors, and app-side revocation. Use a dedicated reviewer account with Watchletic Club and representative data. Provide reviewer credentials only through OpenAI&apos;s secure reviewer field.

The implementation follows OpenAI&apos;s current official guidance for [authentication](https://developers.openai.com/plugins/build/auth), [tool design](https://developers.openai.com/plugins/plan/tools), [plugin guidelines](https://developers.openai.com/plugins/app-guidelines), and [app review](https://developers.openai.com/plugins/deploy/app-review). The universal catalog does not expose subscription purchasing or a separate ChatGPT-only endpoint.
