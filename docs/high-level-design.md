# High-level design

Researchers need to try opposing chronological claims without changing the original field notes, find identifiers or earlier published dossiers.

```mermaid
flowchart TB
    B["Local browser sessions"] --> A["Loopback API and application operations"]
    T["Headless acceptance adapter"] --> A
    A --> D["StrataLedger domain services"]
    D --> S[("SQLite state audit and receipts")]
    A --> J["Bounded preview and export jobs"]
    J --> D
    J --> F["Content-addressed attachments and selected manifests"]
    O["Independent reference checker"] --> F
```

Both adapters call the same application operation. The read side exposes an explicit snapshot revision. The write side serialises short SQLite transactions. A job reads a pinned snapshot outside the writer lock and compares its base before publishing. The reference checker shares the input representation only and computes the answer independently.

## Business flow

```mermaid
flowchart LR
    S0["Record context and finds"] --> S1["Accept immutable observation"] --> S2["Resolve aliases"] --> S3["Fork evidence interpretation"] --> S4["Collapse phases and check order"] --> S5["Review corrections and publish"]
```

## Components

| Component | Requirements | Input | Output |
| --- | --- | --- | --- |
| [Observation intake and evidence versions](design/observations.md) | SL01, SL03 | Area, context sheet, find description and attachment digest | Accepted immutable observation revision or row diagnostics |
| [Reviewed find identity and alias resolution](design/aliases.md) | SL02, SL09 | Canonical and temporary IDs, expected revisions and supervisor decision | Stable canonical redirect plus original records |
| [Independent contributor assertions and branch review](design/assertions.md) | SL03, SL04, SL07 | Accepted evidence watermark, relationship assertion and branch selection | Versioned interpretation with accepted, rejected and unresolved evidence |
| [Phase equivalence and partial chronology](design/chronology.md) | SL05, SL06, SL07 | Selected assertions and stable contexts | Phase groups, strict partial order and explanatory contradictions |
| [Correction impact and branch comparisons](design/corrections.md) | SL07, SL08 | Old and corrected observation revisions plus reference index | Visible impact notices and explicit branch decisions |
| [Dossier export restore and recovery](design/dossiers.md) | SL09, SL10 | Frozen branch/evidence watermark, original digest map and decisions | Reproducible dossier and exact restored aliases and graph |

## Commit protocol

```mermaid
sequenceDiagram
    actor U as Local desk
    participant C as Command service
    participant D as SQLite
    U->>C: command ID target revision and typed payload
    C->>D: BEGIN IMMEDIATE and lookup receipt
    alt Identical retry
        C-->>U: Original stored outcome
    else New command
        C->>D: Check role and current expected revision
        C->>D: Domain mutation audit and receipt then commit
        C-->>U: Record revision and commit sequence
    end
```

The command hash covers operation, authorised actor, target and canonical typed payload. A new intent uses a new command ID. An interrupted response can be resolved by receipt lookup. A stale edit gives VERSION_CONFLICT and a changed payload with the same ID gives COMMAND_CONFLICT.

## Review lifecycle

```mermaid
stateDiagram-v2
    [*] --> DRAFT
    DRAFT --> CHECKED: graph and evidence validated
    CHECKED --> DRAFT: edit invalidates the check
    CHECKED --> IN_REVIEW: submit pinned branch
    IN_REVIEW --> DRAFT: returned with reason
    IN_REVIEW --> PUBLISHED: accepted consistent dossier
    PUBLISHED --> [*]
```

Target 20,000 contexts, 100,000 assertions and 20 branches. Target a 10,000-edge branch check within five seconds. Keep matrix closure only in the small reference checker. Use adjacency, unions and SCC in production. Bound diagnostic witnesses and reachability caching.
