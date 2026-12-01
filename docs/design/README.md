# Component designs

| Component | Requirements | Input | Output |
| --- | --- | --- | --- |
| [Observation intake and evidence versions](observations.md) | SL01, SL03 | Area, context sheet, find description and attachment digest | Accepted immutable observation revision or row diagnostics |
| [Reviewed find identity and alias resolution](aliases.md) | SL02, SL09 | Canonical and temporary IDs, expected revisions and supervisor decision | Stable canonical redirect plus original records |
| [Independent contributor assertions and branch review](assertions.md) | SL03, SL04, SL07 | Accepted evidence watermark, relationship assertion and branch selection | Versioned interpretation with accepted, rejected and unresolved evidence |
| [Phase equivalence and partial chronology](chronology.md) | SL05, SL06, SL07 | Selected assertions and stable contexts | Phase groups, strict partial order and explanatory contradictions |
| [Correction impact and branch comparisons](corrections.md) | SL07, SL08 | Old and corrected observation revisions plus reference index | Visible impact notices and explicit branch decisions |
| [Dossier export restore and recovery](dossiers.md) | SL09, SL10 | Frozen branch/evidence watermark, original digest map and decisions | Reproducible dossier and exact restored aliases and graph |

Each design links exact domain requirements to acceptance cases. See the [application architecture](../high-level-design.md) and [record model](../data-model.md).
