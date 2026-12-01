# Observation intake and evidence versions

| Boundary | Contract |
| --- | --- |
| Input | Area, context sheet, find description and attachment digest |
| Output | Accepted immutable observation revision or row diagnostics |
| API | POST /observations and POST /observations/{id}/accept |
| Requirements | SL01, SL03 |
| Acceptance | SL-A01, SL-A03 |

```mermaid
flowchart TD
    N0["Validate required fields, stable IDs, defined coordinate units and sketch digest"] --> N1
    N1["Accept a frozen revision and increment the recorded evidence watermark with the acceptance audit"] --> N2
    N2["Correct with a new immutable accepted revision referencing the predecessor"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Validate required fields, stable IDs, defined coordinate units and sketch digest. Keep unpublished records in a staging view.

2. Accept a frozen revision and increment the recorded evidence watermark with the acceptance audit. The interpretation API can only point to observation revision IDs.

3. Correct with a new immutable accepted revision referencing the predecessor. Do not mutate original found coordinates, text or attachment identity.

## Failure and consistency

Keep observations and claims in separate record families and screens. An unsupported private or biological record is outside this fictional scope.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
