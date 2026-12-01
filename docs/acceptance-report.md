# Acceptance evidence

This is the design baseline. Each check is scheduled for the application implementation stage. Store the actual command, input/build digests, seed, expected result, observed result and evidence path when a check is run. Use the [evidence schema](../schemas/shared/acceptance-evidence.schema.json).

| Check | Required result | Status | Observed evidence |
| --- | --- | --- | --- |
| SL-A01 | Record and accept a context sheet, then correct it. Verify that the first accepted revision remains unchanged and interpretation fields cannot overwrite observations. | NOT RUN | Pending implementation |
| SL-A02 | Merge temporary labels while another session edits one source. The stale command fails. After an accepted merge and retry, every reference resolves to the canonical ID exactly once. | NOT RUN | Pending implementation |
| SL-A03 | Create two branches choosing opposite disputed relationships. Both preserve the original assertions and show their different conclusions; merging demands a decision. | NOT RUN | Pending implementation |
| SL-A04 | Compare equivalence collapse and BEFORE reachability against an independent exhaustive closure checker on 300 graphs with at most 20 contexts. Include contradictions created only after SAME_PHASE collapse. | NOT RUN | Pending implementation |
| SL-A05 | With A BEFORE C and B BEFORE C, show A and B as incomparable. A branch comparison or export must not invent A BEFORE B from display order. | NOT RUN | Pending implementation |
| SL-A06 | Correct an observation supporting a published edge. The old package remains reproducible and a new impact notice identifies affected branches and publications. | NOT RUN | Pending implementation |
| SL-A07 | Terminate during branch publication and reviewed alias merge. Recovery preserves complete references and receipts, with no half-published chronology. | NOT RUN | Pending implementation |
| SL-A08 | Reimport a dossier into an empty workspace and independently verify attachment digests, alias resolution, accepted edges and unresolved assertion counts. | NOT RUN | Pending implementation |

For performance, record the actual desktop, interpreter, fixture size and shape, configured limits, five runs, the median, slowest result and peak RSS. Preserve failures and interrupted runs with their status. Commands and evidence remain pending until the runtime and independent checker exist.
