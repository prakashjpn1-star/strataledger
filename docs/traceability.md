# Requirement traceability

The requirement and check IDs are those in the source chapter. All listed checks are planned.

| Requirement | Expected behaviour | Design | Acceptance checks |
| --- | --- | --- | --- |
| SL01 | Capture structured context sheets, finds and attachment digests with required-field checks and acceptance revisions. | [Observation intake and evidence versions](design/observations.md) | SL-A01 |
| SL02 | Track temporary labels and canonical IDs, preserving alias history and every referenced observation through a reviewed merge. | [Reviewed find identity and alias resolution](design/aliases.md) | SL-A02 |
| SL03 | Store contradictory contributor assertions independently and distinguish observation from interpretation in both storage and UI. | [Independent contributor assertions and branch review](design/assertions.md), [Observation intake and evidence versions](design/observations.md) | SL-A01, SL-A03 |
| SL04 | Build interpretation branches with a frozen evidence watermark and independent assertion-selection decisions. | [Independent contributor assertions and branch review](design/assertions.md) | SL-A03, SL-A07 |
| SL05 | Collapse SAME_PHASE groups and detect self-contradictions or chronological cycles, returning a minimal explanatory cycle path where found. | [Phase equivalence and partial chronology](design/chronology.md) | SL-A04 |
| SL06 | Offer partial chronological ordering without assigning invented absolute dates to incomparable contexts. | [Phase equivalence and partial chronology](design/chronology.md) | SL-A04, SL-A05 |
| SL07 | Compare branches by assertion choice, derived order and unresolved questions. A branch merge requires explicit conflict decisions. | [Independent contributor assertions and branch review](design/assertions.md), [Phase equivalence and partial chronology](design/chronology.md), [Correction impact and branch comparisons](design/corrections.md) | SL-A03, SL-A05 |
| SL08 | Show correction impacts on interpretations and publications without changing their original evidence references. | [Correction impact and branch comparisons](design/corrections.md) | SL-A06 |
| SL09 | Support concurrent review, repeat-safe merges and complete recovery after interruption under the common command protocol. | [Reviewed find identity and alias resolution](design/aliases.md), [Dossier export restore and recovery](design/dossiers.md) | SL-A02, SL-A07 |
| SL10 | Export an interpretation dossier containing source observations, selected and disputed assertions, aliases and reproducible chronology checks. | [Dossier export restore and recovery](design/dossiers.md) | SL-A06, SL-A08 |

The [engineering contracts](engineering-contracts.md) cover offline operation, collaboration, acceptance evidence and recovery across every component.
