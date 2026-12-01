# Records and persistence

Core records are excavation area, context, field observation, find, attachment digest, relationship assertion, assertion status, interpretation branch, review decision and publication. A field observation is an immutable revision after acceptance. Interpretations refer to observation IDs and cannot edit them. The baseline uses context relationships and hand-entered coordinates; it does not require 3D reconstruction, image recognition or automatic archaeological conclusions.

```mermaid
erDiagram
    CONTEXT ||--o{ OBSERVATION : records
    OBSERVATION ||--o{ ASSERTION_EVIDENCE : supports
    FIND ||--o{ FIND_ALIAS : resolves
    ASSERTION ||--o{ BRANCH_DECISION : reviewed
    BRANCH_REVISION ||--o{ BRANCH_DECISION : pins
    BRANCH_REVISION ||--o{ DOSSIER : publishes
    OBSERVATION ||--o{ IMPACT_NOTICE : affects
```

The [SQLite structure](../database/schema.sql) models stable logical identity separately from immutable version identities. The command service enforces valid transitions and semantic, graph and aggregate constraints under the writer transaction. DDL uniqueness and foreign keys provide final protection for identity integrity.

Use a monotone commit sequence and store UTC instants as signed 64-bit milliseconds. Send wide integers as exact decimal strings. Canonical JSON uses UTF-8, sorted object keys, retained semantic array order and no insignificant whitespace. Digest actual source and artifact bytes with SHA-256. Keep attachments by verified digest and pin files referenced by a report or backup.

Each selected publication records its complete input identities and rules. A correction appends its predecessor link and creates a separate new review. Export bytes and the SQLite domain commit have separate boundaries. A complete domain publication creates a pending artifact selection that can be regenerated without another domain effect.
