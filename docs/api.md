# Loopback API and command contracts

Use JSON at /v1 with a local session actor and a correlation ID. Browser and headless operations share validations. The [contract catalogue](../schemas/README.md) describes transport shapes and domain-specific fixtures.

| Route | Response | Owner |
| --- | --- | --- |
| POST /observations | Accepted immutable observation revision or row diagnostics | Observation intake and evidence versions |
| POST /observations/{id}/accept | Accepted immutable observation revision or row diagnostics | Observation intake and evidence versions |
| POST /find-merges | Stable canonical redirect plus original records | Reviewed find identity and alias resolution |
| POST /assertions | Versioned interpretation with accepted, rejected and unresolved evidence | Independent contributor assertions and branch review |
| POST /branches | Versioned interpretation with accepted, rejected and unresolved evidence | Independent contributor assertions and branch review |
| POST /branches/{id}/review | Versioned interpretation with accepted, rejected and unresolved evidence | Independent contributor assertions and branch review |
| POST /branches/{id}/check | Phase groups, strict partial order and explanatory contradictions | Phase equivalence and partial chronology |
| GET /branches/{id}/relations | Phase groups, strict partial order and explanatory contradictions | Phase equivalence and partial chronology |
| POST /observations/{id}/correct | Visible impact notices and explicit branch decisions | Correction impact and branch comparisons |
| GET /impacts | Visible impact notices and explicit branch decisions | Correction impact and branch comparisons |
| POST /dossiers | Reproducible dossier and exact restored aliases and graph | Dossier export restore and recovery |
| GET /dossiers/{id} | Reproducible dossier and exact restored aliases and graph | Dossier export restore and recovery |

Additional read operations expose GET /commands/{command_id}, GET /jobs/{id}, GET /health and GET /ready. POST /jobs/{id}/cancel requests cancellation before publication. Read pagination pins a revision and defaults to 50 records, with a proposed maximum of 200 records per page.

## Mutations

Use the [command envelope](../schemas/command.schema.json) with the route-specific payload. Actor identity matches the local session. Body target IDs must agree with path IDs. expected_revision uses zero only for creation. Multi-record edits carry every revision they check. Command hashing excludes transport headers and includes operation, actor, target, expected revisions and payload.

1. Parse the bounded request and canonicalise typed fields.
2. Begin the writer transaction and look up the command ID within its authorised scope.
3. Return the original stored result when the canonical payload matches. Return COMMAND_CONFLICT for changed content.
4. Recheck roles, expected revisions and domain rules. Store domain changes, audit event and receipt together. A rejected command never creates a domain mutation.
5. Return the resulting revision and commit sequence. A lost response is resolved with the same command ID.

Errors include code, explanation, exact blockers and current revision where relevant. Use 400 for malformed JSON, 403 for a forbidden role, 404 for an unknown record, 409 for stale revisions or conflict, 413 for oversized input, 422 for invalid semantics and 503 for a bounded busy/admission failure. Display invalid, unknown and missing states separately.

Review/export jobs use QUEUED, RUNNING, CANCEL_REQUESTED, CANCELLED, FAILED or COMPLETE. A complete run has a pinned input digest and a complete output. LIMIT is an explicit incomplete outcome and never a successful publication.
