# Phase equivalence and partial chronology

| Boundary | Contract |
| --- | --- |
| Input | Selected assertions and stable contexts |
| Output | Phase groups, strict partial order and explanatory contradictions |
| API | POST /branches/{id}/check and GET /branches/{id}/relations |
| Requirements | SL05, SL06, SL07 |
| Acceptance | SL-A04, SL-A05, SL-A03 |

```mermaid
flowchart TD
    N0["Union accepted SAME_PHASE endpoints and choose the minimum context ID as canonical phase representative"] --> N1
    N1["Map accepted BEFORE edges to phase representatives"] --> N2
    N2["For a collapsed contradiction connect original endpoints within each phase by shortest deterministic SAME_PHASE equality paths"] --> N3
    N3["For a consistent graph use topological layers as a display aid"]
    N3 --> R["Return result with pinned input IDs"]
```

## Operation

1. Union accepted SAME_PHASE endpoints and choose the minimum context ID as canonical phase representative. Retain equality edges for witness reconstruction.

2. Map accepted BEFORE edges to phase representatives. A self-edge is contradictory. Use SCC discovery for inter-phase cycles and extract a simple cycle without redundant repeated nodes.

3. For a collapsed contradiction connect original endpoints within each phase by shortest deterministic SAME_PHASE equality paths. Emit exact assertion IDs. For a cyclic SCC, prefer a shortest simple BEFORE cycle when the configured diagnostic bound permits. Report diagnostic LIMIT explicitly if a full minimum witness is not computed.

4. For a consistent graph use topological layers as a display aid. Determine strict reachability with indexed adjacency and bounded memoisation. No path either way means incomparable, irrespective of display order.

## Failure and consistency

UNKNOWN has no BEFORE edge yet remains an open question. Never assign absolute dates or total order to incomparable contexts.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
