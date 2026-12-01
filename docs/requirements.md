# Product and software requirements

Researchers need to try opposing chronological claims without changing the original field notes, find identifiers or earlier published dossiers. A fictional field team near Hampi records a paved courtyard, a brick threshold and a drain. All sketches and manufactured finds are invented.

| Role | Work |
| --- | --- |
| Recorder | Captures a context sheet, finds and original evidence. |
| Supervisor | Accepts observations and reviews merges and corrections. |
| Researcher | Selects assertions in an interpretation branch. |
| Reviewer | Resolves branch conflicts and checks the dossier against its evidence. |

## Working journey

1. Record context and finds.
2. Accept immutable observation.
3. Resolve aliases.
4. Fork evidence interpretation.
5. Collapse phases and check order.
6. Review corrections and publish.

## Domain rules

The fictional chronology model supports BEFORE, SAME_PHASE and UNKNOWN. SAME_PHASE forms explicit equivalence groups. Collapse each group before checking BEFORE relationships. A BEFORE edge within one equivalence group is a contradiction; cycles between groups are also contradictions. UNKNOWN is an unresolved assertion, not an edge that can be discarded as if disproved. Branches may contain disputed assertions, but a published consistent chronology must mark them accepted, rejected or unresolved.

Multiple contributors can assert different relationships between the same contexts. Preserve them as separate assertions with evidence and authorship. A review decision selects which assertions contribute to a branch's accepted chronology. Rejecting an assertion must not erase the evidence or another branch's choice. If an observation correction changes evidence used by a published interpretation, create an impact notice requiring review.

Find identifiers are stable. Temporary field labels can become aliases for a canonical ID through an explicit merge. A merge preserves both source records and must not merge two incompatible physical-object descriptions without a supervisor decision. Specimens, human remains and biological analysis are outside scope; all examples use invented built features and manufactured objects.

## Functional requirements

| ID | Required behaviour | Acceptance |
| --- | --- | --- |
| SL01 | Capture structured context sheets, finds and attachment digests with required-field checks and acceptance revisions. | SL-A01 |
| SL02 | Track temporary labels and canonical IDs, preserving alias history and every referenced observation through a reviewed merge. | SL-A02 |
| SL03 | Store contradictory contributor assertions independently and distinguish observation from interpretation in both storage and UI. | SL-A01, SL-A03 |
| SL04 | Build interpretation branches with a frozen evidence watermark and independent assertion-selection decisions. | SL-A03, SL-A07 |
| SL05 | Collapse SAME_PHASE groups and detect self-contradictions or chronological cycles, returning a minimal explanatory cycle path where found. | SL-A04 |
| SL06 | Offer partial chronological ordering without assigning invented absolute dates to incomparable contexts. | SL-A04, SL-A05 |
| SL07 | Compare branches by assertion choice, derived order and unresolved questions. A branch merge requires explicit conflict decisions. | SL-A03, SL-A05 |
| SL08 | Show correction impacts on interpretations and publications without changing their original evidence references. | SL-A06 |
| SL09 | Support concurrent review, repeat-safe merges and complete recovery after interruption under the common command protocol. | SL-A02, SL-A07 |
| SL10 | Export an interpretation dossier containing source observations, selected and disputed assertions, aliases and reproducible chronology checks. | SL-A06, SL-A08 |

## Environment and quality

Use a single offline Linux desktop and several independent local browser sessions. The reference is installed Python standard library, SQLite and local HTML/CSS/JavaScript. Inventory the actual toolchain before implementation. Use original fictional data only. Store UTC milliseconds and exact domain quantities with declared units. Encode wide integers as canonical decimal strings. Preserve exact versions, command receipts, audit history and immutable publications.

Target 20,000 contexts, 100,000 assertions and 20 branches. Target a 10,000-edge branch check within five seconds. Keep matrix closure only in the small reference checker. Use adjacency, unions and SCC in production. Bound diagnostic witnesses and reachability caching. Aim for at most 1 GiB process RSS and two background workers. These are proposed thresholds. Collect five runs, median, slowest and peak RSS on the recorded desktop.

## Delivery

Start with accepted context records and the independent graph checker. Add alias merges, conflicting assertions and branch decisions. Complete correction notices, comparisons and dossier publication before multi-session recovery. Consider cross-season reconciliation only after the baseline is verified.

[Source extraction](source/product-chapter.md) · [Design](high-level-design.md) · [Acceptance plan](acceptance-plan.md)
