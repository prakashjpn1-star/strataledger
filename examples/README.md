# Fictional examples

These fixtures use original Indian settings and hand-derived expectations. They are static inputs and expected results. Actual acceptance runs and timing evidence belong to implementation. Use the stated scenario preconditions when arranging records.

- [threshold-sheet](threshold-sheet.json) · [Schema](../schemas/observation.schema.json). Original observation and manufactured find in a fictional Hampi-area scenario.
- [competing-assertions](competing-assertions.json) · [Schema](../schemas/assertions.schema.json). The two additional fictional observation IDs are prerequisites for this independent scenario.
- [courtyard-branch](courtyard-branch.json) · [Schema](../schemas/branch.schema.json). Assume the three observation IDs and four assertions were accepted by the hypothetical watermark 10.
- [partial-order-oracle](partial-order-oracle.json) · [Schema](../schemas/chronology-oracle.schema.json). Both precede the drain. Courtyard and threshold remain incomparable.
- [collapsed-contradiction-oracle](collapsed-contradiction-oracle.json) · [Schema](../schemas/chronology-oracle.schema.json). A separate hypothesis accepts SAME_PHASE and BEFORE on the same endpoints. The collapse produces a contradiction.

See the [walkthrough](../docs/browser.md) for the normal and recovery journeys.
