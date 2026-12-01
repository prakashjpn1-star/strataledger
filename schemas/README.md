# JSON Schema catalogue

The version-1 files define structural requirements using JSON Schema 2020-12. Semantic cross-record checks stay in the application operation. All timestamps and large counters have canonical decimal strings. UTC instants must fit signed Int64 and supplied identifiers follow the ASCII scheme. Full publication identity is stored with the manifest and project-specific report detail.

- [command](command.schema.json) — One write intent. Path target and local session actor must match the body. The endpoint selects the payload contract.
- [receipt](receipt.schema.json) — Accepted immutable command result, audit join and monotone commit sequence.
- [error](error.schema.json) — Error envelope. Common codes include INVALID_INPUT, VERSION_CONFLICT, COMMAND_CONFLICT, BODY_LIMIT, LIMIT, PUBLICATION_BLOCKED.
- [manifest](manifest.schema.json) — Output manifest and reproducibility evidence. Runtime must reject symlinks, dot segments, duplicate paths and digest mismatches.
- [observation](observation.schema.json) — Immutable accepted field record identity. Hand-entered positions are local millimetre offsets from a named datum.
- [assertions](assertions.schema.json) — Claims remain independently authored even when they refer to the same pair. The branch selects how to treat each claim.
- [branch](branch.schema.json) — Review selections are independent between branches. All referenced observations/assertions must exist at the frozen watermark.
- [alias-merge](alias-merge.schema.json) — Reviewed canonicalisation request, which retains both original find records.
- [chronology-oracle](chronology-oracle.schema.json) — Small-case expected graph outcome. Full-scale storage uses indexed adjacency and queryable reachability rather than a dense all-pairs array.
- [dossier-detail](dossier-detail.schema.json) — Pinned dossier provenance sufficient to reproduce alias and chronology views offline.
