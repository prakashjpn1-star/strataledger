# Correction impact and branch comparisons

| Boundary | Contract |
| --- | --- |
| Input | Old and corrected observation revisions plus reference index |
| Output | Visible impact notices and explicit branch decisions |
| API | POST /observations/{id}/correct and GET /impacts |
| Requirements | SL07, SL08 |
| Acceptance | SL-A03, SL-A05, SL-A06 |

```mermaid
flowchart TD
    N0["Index accepted observation revision IDs by asserting record, branch selection and published dossier"] --> N1
    N1["On correction, create impact notices referencing the old and new observation IDs and map affected assertions and branches without replacing any cached published graph"] --> N2
    N2["A reviewer compares the exact observations and creates a successor selection"]
    N2 --> R["Return result with pinned input IDs"]
```

## Operation

1. Index accepted observation revision IDs by asserting record, branch selection and published dossier.

2. On correction, create impact notices referencing the old and new observation IDs and map affected assertions and branches without replacing any cached published graph.

3. A reviewer compares the exact observations and creates a successor selection. A merge or replacement needs review when earlier evidence is unresolved or no longer available at the new watermark.

## Failure and consistency

Discovering a new interpretation never changes the provenance of a selected published dossier.

The browser displays source record IDs and exact blockers. Recheck mutable preconditions in the writer transaction. Store ordered audit evidence with the change and command receipt. Retry after commit resolves the original receipt. Cancel staged work before its publication boundary.

[Acceptance plan](../acceptance-plan.md) · [API contracts](../api.md)
