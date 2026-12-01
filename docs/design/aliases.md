# Reviewed find identity and alias resolution

| Boundary | Contract |
| --- | --- |
| Input | Canonical and temporary IDs, expected revisions and supervisor decision |
| Output | Stable canonical redirect plus original records |
| API | POST /find-merges |
| Requirements | SL02, SL09 |
| Acceptance | SL-A02, SL-A07 |

```mermaid
flowchart TD
    N0["Resolve each ID to its current root"] --> N1
    N1["Inside one transaction compare both source revisions, link the losing identity to the reviewed canonical root and retain every alias and observation reference"] --> N2
    N2["Resolve a reference by traversing the alias links against the selected version or use a verifiable materialised index"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Resolve each ID to its current root. Reject cycles, deleted references or incompatible descriptions without explicit supervisor decision.

2. Inside one transaction compare both source revisions, link the losing identity to the reviewed canonical root and retain every alias and observation reference.

3. Resolve a reference by traversing the alias links against the selected version or use a verifiable materialised index. Deduplicate reports by canonical ID while retaining the original source links.

## Failure and consistency

A stale merge cannot absorb edits. An identical retry returns the same merge receipt and does not append a redirect.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
