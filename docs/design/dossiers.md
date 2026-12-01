# Dossier export restore and recovery

| Boundary | Contract |
| --- | --- |
| Input | Frozen branch/evidence watermark, original digest map and decisions |
| Output | Reproducible dossier and exact restored aliases and graph |
| API | POST /dossiers and GET /dossiers/{id} |
| Requirements | SL09, SL10 |
| Acceptance | SL-A02, SL-A07, SL-A06, SL-A08 |

```mermaid
flowchart TD
    N0["Review graph contradictions, unresolved assertions, alias heads and selected observations"] --> N1
    N1["Commit the frozen dossier payload, evidence digests and receipt, then stage, verify and publish files atomically"] --> N2
    N2["Restore to an empty workspace, verify attachments and compatibility first and independently recompute alias targets, quotient edges and unresolved counts"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Review graph contradictions, unresolved assertions, alias heads and selected observations. A consistent dossier may keep UNKNOWN or explicitly unresolved assertions.

2. Commit the frozen dossier payload, evidence digests and receipt, then stage, verify and publish files atomically.

3. Restore to an empty workspace, verify attachments and compatibility first and independently recompute alias targets, quotient edges and unresolved counts.

## Failure and consistency

Process failure exposes the previous selection or the complete new dossier. It cannot leave a half-merged identity or partial membership.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
