# Browser journeys

A fictional field team near Hampi records a paved courtyard, a brick threshold and a drain. All sketches and manufactured finds are invented.

| Screen | Information and actions |
| --- | --- |
| Context sheet | Recorded observations and accepted revisions, with original sketch hashes. |
| Find register | Canonical finds, temporary labels, source descriptions and merge preview. |
| Relationship matrix | Contributor assertions and derived reachability marked differently. |
| Branch comparison | Selected and disputed assertions, equivalence differences and incomparable contexts. |
| Dossier review | Published evidence references, unresolved questions, and correction impact notices. |

```mermaid
flowchart LR
    S0["Read pinned state"] --> S1["Prepare deliberate edit"] --> S2["Store pending command ID"] --> S3["Send and await accepted receipt"] --> S4["Refresh state with exact outcome"]
```

State changes are explicit, with labelled controls, visible keyboard focus and accessible record tables. Keep a pending ID across refresh. Resolve uncertain responses with the original receipt, then update the snapshot. Show a revision conflict with current values and let the user deliberately submit a fresh edit rather than overwriting another desk. Every aggregate count opens its backing records.

## Complete walkthrough

A recorder accepts the brick threshold sheet with an original sketch. A researcher marks threshold BEFORE drain, and another branch records SAME_PHASE. Choosing both is contradictory after collapsing the phase. A third context BEFORE drain need not be ordered against the threshold. Correcting the threshold observation opens an impact notice while the original dossier remains reproducible.

## Failure and recovery

Open two local sessions against the same staged record, accept the first edit and attempt the second with the old revision. The second desk sees a conflict and the accepted revision. Drop a response after commit, look up the original receipt and confirm one domain effect. Interrupt export while staged bytes are incomplete and reopen the previous complete manifest. Record actual observed outcomes during implementation.
