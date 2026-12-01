# StrataLedger source chapter

## Purpose and intended users

StrataLedger is a field-recording and interpretation workspace for a fictional archaeological excavation. It is for recorders, supervisors and researchers who need to connect observations, finds and alternative explanations without losing what was originally recorded. A team can record a context, attach an original sketch, describe relationships and build several possible chronological interpretations. The difficult part is allowing the interpretation to change while the field evidence remains stable and traceable.

## Complete workflow and core records

A recorder creates context sheets and identifies recovered fictional objects. A supervisor checks the records, resolves duplicate temporary labels and accepts an observation revision. Researchers build interpretation branches from those accepted observations. They can compare hypotheses, review contradictory relationships and publish a research package with explicitly unresolved questions.

Core records are excavation area, context, field observation, find, attachment digest, relationship assertion, assertion status, interpretation branch, review decision and publication. A field observation is an immutable revision after acceptance. Interpretations refer to observation IDs and cannot edit them. The baseline uses context relationships and hand-entered coordinates; it does not require 3D reconstruction, image recognition or automatic archaeological conclusions.

## Exact domain contracts

The fictional chronology model supports BEFORE, SAME_PHASE and UNKNOWN. SAME_PHASE forms explicit equivalence groups. Collapse each group before checking BEFORE relationships. A BEFORE edge within one equivalence group is a contradiction; cycles between groups are also contradictions. UNKNOWN is an unresolved assertion, not an edge that can be discarded as if disproved. Branches may contain disputed assertions, but a published consistent chronology must mark them accepted, rejected or unresolved.

Multiple contributors can assert different relationships between the same contexts. Preserve them as separate assertions with evidence and authorship. A review decision selects which assertions contribute to a branch's accepted chronology. Rejecting an assertion must not erase the evidence or another branch's choice. If an observation correction changes evidence used by a published interpretation, create an impact notice requiring review.

Find identifiers are stable. Temporary field labels can become aliases for a canonical ID through an explicit merge. A merge preserves both source records and must not merge two incompatible physical-object descriptions without a supervisor decision. Specimens, human remains and biological analysis are outside scope; all examples use invented built features and manufactured objects.

## Mandatory functional requirements

- SL01 Capture structured context sheets, finds and attachment digests with required-field checks and acceptance revisions. (A01)

- SL02 Track temporary labels and canonical IDs, preserving alias history and every referenced observation through a reviewed merge. (A02)

- SL03 Store contradictory contributor assertions independently and distinguish observation from interpretation in both storage and UI. (A01, A03)

- SL04 Build interpretation branches with a frozen evidence watermark and independent assertion-selection decisions. (A03, A07)

- SL05 Collapse SAME_PHASE groups and detect self-contradictions or chronological cycles, returning a minimal explanatory cycle path where found. (A04)

- SL06 Offer partial chronological ordering without assigning invented absolute dates to incomparable contexts. (A04, A05)

- SL07 Compare branches by assertion choice, derived order and unresolved questions. A branch merge requires explicit conflict decisions. (A03, A05)

- SL08 Show correction impacts on interpretations and publications without changing their original evidence references. (A06)

- SL09 Support concurrent review, repeat-safe merges and complete recovery after interruption under the common command protocol. (A02, A07)

- SL10 Export an interpretation dossier containing source observations, selected and disputed assertions, aliases and reproducible chronology checks. (A06, A08)

## Browser experience

Provide context sheets, a find register, a relationship matrix, an assertion discussion panel, a branch comparison screen and a publication checklist. The relationship view must distinguish recorded assertions from derived reachability. Selecting a conclusion opens the observations and review decisions supporting it. Unresolved relationships remain visible in the final dossier.

## Acceptance cases

- SL-A01 Record and accept a context sheet, then correct it. Verify that the first accepted revision remains unchanged and interpretation fields cannot overwrite observations.

- SL-A02 Merge temporary labels while another session edits one source. The stale command fails. After an accepted merge and retry, every reference resolves to the canonical ID exactly once.

- SL-A03 Create two branches choosing opposite disputed relationships. Both preserve the original assertions and show their different conclusions; merging demands a decision.

- SL-A04 Compare equivalence collapse and BEFORE reachability against an independent exhaustive closure checker on 300 graphs with at most 20 contexts. Include contradictions created only after SAME_PHASE collapse.

- SL-A05 With A BEFORE C and B BEFORE C, show A and B as incomparable. A branch comparison or export must not invent A BEFORE B from display order.

- SL-A06 Correct an observation supporting a published edge. The old package remains reproducible and a new impact notice identifies affected branches and publications.

- SL-A07 Terminate during branch publication and reviewed alias merge. Recovery preserves complete references and receipts, with no half-published chronology.

- SL-A08 Reimport a dossier into an empty workspace and independently verify attachment digests, alias resolution, accepted edges and unresolved assertion counts.

## Delivery milestones and growth

Start with accepted context records and the independent chronology checker. Add aliases, conflicting assertions and interpretation branches. Then build branch comparison, correction notices and a complete dossier workflow. Target 20,000 contexts, 100,000 assertions and 20 branches; a 10,000-edge branch check should finish within five seconds. Optional growth includes cross-season context reconciliation and controlled scholarly annotations, keeping every earlier observation and interpretation reproducible.
