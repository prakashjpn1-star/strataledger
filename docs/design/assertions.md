# Independent contributor assertions and branch review

| Boundary | Contract |
| --- | --- |
| Input | Accepted evidence watermark, relationship assertion and branch selection |
| Output | Versioned interpretation with accepted, rejected and unresolved evidence |
| API | POST /assertions, POST /branches and POST /branches/{id}/review |
| Requirements | SL03, SL04, SL07 |
| Acceptance | SL-A01, SL-A03, SL-A07, SL-A05 |

```mermaid
flowchart TD
    N0["Record BEFORE, SAME_PHASE and UNKNOWN as separate authored assertions with evidence IDs"] --> N1
    N1["A branch pins evidence watermark and an explicit disposition for each considered assertion"] --> N2
    N2["Compare assertion choices, derived equivalence, reachability and unresolved IDs"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Record BEFORE, SAME_PHASE and UNKNOWN as separate authored assertions with evidence IDs. Reverse or conflicting assertions remain separate rows.

2. A branch pins evidence watermark and an explicit disposition for each considered assertion. Only ACCEPTED SAME_PHASE and BEFORE affect the graph. UNKNOWN remains unresolved.

3. Compare assertion choices, derived equivalence, reachability and unresolved IDs. Branch integration requires a reasoned decision for each inconsistent choice and a new branch revision.

## Failure and consistency

One branch rejecting an assertion cannot alter another branch or erase its sources. A publication keeps disputed records and statuses.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
