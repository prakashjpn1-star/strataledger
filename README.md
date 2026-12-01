# StrataLedger

Researchers need to try opposing chronological claims without changing the original field notes, find identifiers or earlier published dossiers.

A fictional field team near Hampi records a paved courtyard, a brick threshold and a drain. All sketches and manufactured finds are invented.

```mermaid
flowchart LR
    S0["Record context and finds"] --> S1["Accept immutable observation"] --> S2["Resolve aliases"] --> S3["Fork evidence interpretation"] --> S4["Collapse phases and check order"] --> S5["Review corrections and publish"]
```

This repository contains the product and engineering design, example inputs and expected outputs. Application implementation and measured acceptance evidence are future milestones.

- [Requirements](docs/requirements.md), [high-level design](docs/high-level-design.md) and [component designs](docs/design/README.md)
- [Data model](docs/data-model.md), [SQLite schema](database/schema.sql), [API](docs/api.md), [schemas](schemas/README.md) and [examples](examples/README.md)
- [Browser walkthrough](docs/browser.md), [acceptance plan](docs/acceptance-plan.md) and [operations](docs/operations.md)

MIT [licence](LICENSE).

See [requirement traceability](docs/traceability.md), [acceptance evidence status](docs/acceptance-report.md), [offline contracts](docs/engineering-contracts.md) and the [source archive](docs/source/README.md). The [MIT licence](LICENSE) covers the repository material.
