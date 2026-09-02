# Errors and concurrency

JSON errors have one stable envelope:

```json
{
  "error": {
    "code": "revision_conflict",
    "message": "The structured workout revision no longer matches.",
    "requestId": "79f544dc-e7e6-45aa-886e-2dbf40a0e11a",
    "details": []
  }
}
```

Important codes include `authentication_required`, `invalid_token`, `premium_required`, `read_only_session`, `validation_failed`, `not_found`, `conflict`, `idempotency_key_required`, `idempotency_key_reused`, `revision_required`, `revision_conflict`, `rate_limit_exceeded`, `raw_data_unavailable`, and `export_format_unavailable`.

Creates and actions require `Idempotency-Key`. Updates and soft deletes additionally require `If-Match` with the resource's `revision`. A successfully replayed mutation returns `Idempotency-Replayed: true`.

Per session, the service allows 120 reads, 30 writes, and 10 raw/bulk export requests per rolling server minute. Rate responses include standard limit metadata and `Retry-After` when blocked.
